<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('X-Content-Type-Options: nosniff');
header('Cache-Control: no-store');

$cachePath = sys_get_temp_dir() . DIRECTORY_SEPARATOR . 'footbillion-ucl-standings.json';
$cacheLock = null;

function releaseCacheLock(): void
{
    global $cacheLock;
    if (is_resource($cacheLock)) {
        flock($cacheLock, LOCK_UN);
        fclose($cacheLock);
        $cacheLock = null;
    }
}

function readStandingsCache(string $path): ?array
{
    if (!is_file($path)) {
        return null;
    }

    $contents = file_get_contents($path);
    if ($contents === false) {
        error_log('FOOTBALLION: could not read standings cache.');
        return null;
    }

    $cache = json_decode($contents, true);
    if (
        json_last_error() !== JSON_ERROR_NONE ||
        !is_array($cache) ||
        !is_string($cache['updatedAt'] ?? null) ||
        strtotime($cache['updatedAt']) === false ||
        !is_array($cache['standings'] ?? null) ||
        $cache['standings'] === []
    ) {
        error_log('FOOTBALLION: standings cache is invalid.');
        return null;
    }

    return $cache;
}

function respondWithStandings(array $data, bool $stale = false): void
{
    releaseCacheLock();
    header('X-Standings-Cache: ' . ($stale ? 'STALE' : 'FRESH'));
    if ($stale) {
        $data['stale'] = true;
    } else {
        unset($data['stale']);
    }
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

function respondWithError(int $status, string $message): void
{
    releaseCacheLock();
    http_response_code($status);
    echo json_encode(['error' => $message], JSON_UNESCAPED_UNICODE);
    exit;
}

function respondWithCacheOrError(?array $cache, int $status, string $message): void
{
    if ($cache !== null) {
        respondWithStandings($cache, true);
    }
    respondWithError($status, $message);
}

$cacheLock = fopen($cachePath . '.lock', 'c');
if ($cacheLock === false) {
    error_log('FOOTBALLION: could not open standings cache lock.');
    $cacheLock = null;
} elseif (!flock($cacheLock, LOCK_EX)) {
    error_log('FOOTBALLION: could not lock standings cache.');
    fclose($cacheLock);
    $cacheLock = null;
}

$cachedStandings = readStandingsCache($cachePath);
if (
    $cachedStandings !== null &&
    strtotime($cachedStandings['updatedAt']) >= time() - 300
) {
    respondWithStandings($cachedStandings);
}

$token = getenv('FOOTBALL_DATA_TOKEN');
if ($token === false || trim($token) === '') {
    respondWithCacheOrError($cachedStandings, 503, 'Set the FOOTBALL_DATA_TOKEN environment variable to enable live standings.');
}

if (!function_exists('curl_init')) {
    respondWithCacheOrError($cachedStandings, 500, 'The PHP cURL extension is required to load live standings.');
}

$curl = curl_init('https://api.football-data.org/v4/competitions/CL/standings');
if ($curl === false) {
    respondWithCacheOrError($cachedStandings, 500, 'Could not initialize the standings request.');
}

curl_setopt_array($curl, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_CONNECTTIMEOUT => 5,
    CURLOPT_TIMEOUT => 12,
    CURLOPT_HTTPHEADER => [
        'Accept: application/json',
        'X-Auth-Token: ' . trim($token),
    ],
]);

$body = curl_exec($curl);
$curlError = curl_error($curl);
$httpStatus = (int)curl_getinfo($curl, CURLINFO_HTTP_CODE);
curl_close($curl);

if ($body === false) {
    error_log('FOOTBALLION: standings provider request failed: ' . $curlError);
    respondWithCacheOrError($cachedStandings, 502, 'The standings provider could not be reached.');
}

if ($httpStatus < 200 || $httpStatus >= 300) {
    error_log('FOOTBALLION: standings provider returned HTTP ' . $httpStatus);
    respondWithCacheOrError(
        $cachedStandings,
        $httpStatus === 429 ? 503 : 502,
        $httpStatus === 429
            ? 'The standings provider rate limit was reached. Try again later.'
            : 'The standings provider rejected the request (HTTP ' . $httpStatus . ').'
    );
}

$payload = json_decode($body, true);
if (json_last_error() !== JSON_ERROR_NONE || !is_array($payload)) {
    error_log('FOOTBALLION: standings provider returned invalid JSON.');
    respondWithCacheOrError($cachedStandings, 502, 'The standings provider returned invalid data.');
}

$totalTable = null;
foreach (($payload['standings'] ?? []) as $table) {
    if (is_array($table) && ($table['type'] ?? null) === 'TOTAL') {
        $totalTable = $table;
        break;
    }
}

if (!is_array($totalTable) || !is_array($totalTable['table'] ?? null)) {
    error_log('FOOTBALLION: standings provider response did not contain a total table.');
    respondWithCacheOrError($cachedStandings, 502, 'The standings provider did not return a total table.');
}

$standings = [];
foreach ($totalTable['table'] as $entry) {
    if (!is_array($entry) || !is_array($entry['team'] ?? null)) {
        error_log('FOOTBALLION: standings provider returned a malformed team row.');
        respondWithCacheOrError($cachedStandings, 502, 'The standings provider returned an invalid team row.');
    }

    $position = filter_var($entry['position'] ?? null, FILTER_VALIDATE_INT);
    $points = filter_var($entry['points'] ?? null, FILTER_VALIDATE_INT);
    $name = $entry['team']['name'] ?? null;

    if ($position === false || $position < 1 || $points === false || !is_string($name) || trim($name) === '') {
        error_log('FOOTBALLION: standings provider returned a malformed team row.');
        respondWithCacheOrError($cachedStandings, 502, 'The standings provider returned an invalid team row.');
    }

    $standings[] = [
        'position' => $position,
        'id' => (int)($entry['team']['id'] ?? $position),
        'name' => $name,
        'points' => $points,
    ];
}

if ($standings === []) {
    respondWithCacheOrError($cachedStandings, 502, 'The standings provider returned no teams.');
}

$result = [
    'updatedAt' => gmdate(DATE_ATOM),
    'standings' => $standings,
];
$encodedResult = json_encode($result, JSON_UNESCAPED_UNICODE);
if ($encodedResult === false) {
    error_log('FOOTBALLION: could not encode standings cache.');
} else {
    $temporaryCachePath = $cachePath . '.' . getmypid() . '.tmp';
    if (file_put_contents($temporaryCachePath, $encodedResult, LOCK_EX) === false) {
        error_log('FOOTBALLION: could not write standings cache.');
    } elseif (!rename($temporaryCachePath, $cachePath)) {
        error_log('FOOTBALLION: could not replace standings cache.');
        unlink($temporaryCachePath);
    }
}

respondWithStandings($result);
