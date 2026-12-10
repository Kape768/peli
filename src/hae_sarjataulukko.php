<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('X-Content-Type-Options: nosniff');
header('Cache-Control: no-store');

function respondWithError(int $status, string $message): void
{
    http_response_code($status);
    echo json_encode(['error' => $message], JSON_UNESCAPED_UNICODE);
    exit;
}

$token = getenv('FOOTBALL_DATA_TOKEN');
if ($token === false || trim($token) === '') {
    respondWithError(503, 'Set the FOOTBALL_DATA_TOKEN environment variable to enable live standings.');
}

if (!function_exists('curl_init')) {
    respondWithError(500, 'The PHP cURL extension is required to load live standings.');
}

$curl = curl_init('https://api.football-data.org/v4/competitions/CL/standings');
if ($curl === false) {
    respondWithError(500, 'Could not initialize the standings request.');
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
    respondWithError(502, 'The standings provider could not be reached.');
}

if ($httpStatus < 200 || $httpStatus >= 300) {
    error_log('FOOTBALLION: standings provider returned HTTP ' . $httpStatus);
    respondWithError(
        $httpStatus === 429 ? 503 : 502,
        $httpStatus === 429
            ? 'The standings provider rate limit was reached. Try again later.'
            : 'The standings provider rejected the request (HTTP ' . $httpStatus . ').'
    );
}

$payload = json_decode($body, true);
if (json_last_error() !== JSON_ERROR_NONE || !is_array($payload)) {
    error_log('FOOTBALLION: standings provider returned invalid JSON.');
    respondWithError(502, 'The standings provider returned invalid data.');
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
    respondWithError(502, 'The standings provider did not return a total table.');
}

$standings = [];
foreach ($totalTable['table'] as $entry) {
    if (!is_array($entry) || !is_array($entry['team'] ?? null)) {
        error_log('FOOTBALLION: standings provider returned a malformed team row.');
        respondWithError(502, 'The standings provider returned an invalid team row.');
    }

    $position = filter_var($entry['position'] ?? null, FILTER_VALIDATE_INT);
    $points = filter_var($entry['points'] ?? null, FILTER_VALIDATE_INT);
    $name = $entry['team']['name'] ?? null;

    if ($position === false || $position < 1 || $points === false || !is_string($name) || trim($name) === '') {
        error_log('FOOTBALLION: standings provider returned a malformed team row.');
        respondWithError(502, 'The standings provider returned an invalid team row.');
    }

    $standings[] = [
        'position' => $position,
        'id' => (int)($entry['team']['id'] ?? $position),
        'name' => $name,
        'points' => $points,
    ];
}

if ($standings === []) {
    respondWithError(502, 'The standings provider returned no teams.');
}

echo json_encode([
    'updatedAt' => gmdate(DATE_ATOM),
    'standings' => $standings,
], JSON_UNESCAPED_UNICODE);
