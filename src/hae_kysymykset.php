<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('X-Content-Type-Options: nosniff');
header('Cache-Control: no-store');

require_once __DIR__ . '/yhteys.php';

$otteluNro = isset($_GET['ottelu']) ? (int)$_GET['ottelu'] : 142;

try {
    $qStmt = $pdo->prepare(
        'SELECT id, ottelu_nro, jarjestys, prompt, placeholder
         FROM kysymykset
         WHERE ottelu_nro = :ottelu_nro AND aktiivinen = 1
         ORDER BY jarjestys ASC, id ASC'
    );
    $qStmt->execute([':ottelu_nro' => $otteluNro]);
    $kysymykset = $qStmt->fetchAll();

    if (!$kysymykset) {
        echo json_encode([
            'ottelu_nro' => $otteluNro,
            'kysymykset' => [],
        ], JSON_UNESCAPED_UNICODE);
        exit;
    }

    $ids = array_column($kysymykset, 'id');
    $placeholders = implode(',', array_fill(0, count($ids), '?'));

    $aStmt = $pdo->prepare(
        "SELECT id, kysymys_id, text, aliases, points, rarity_label
         FROM vastaukset
         WHERE kysymys_id IN ({$placeholders})
         ORDER BY id ASC"
    );
    $aStmt->execute($ids);
    $kaikkiVastaukset = $aStmt->fetchAll();

    $vastauksetByQ = [];
    $footbillionSeen = [];

    foreach ($kaikkiVastaukset as $row) {
        $qid = (int)$row['kysymys_id'];
        $points = (int)$row['points'];
        $label = (string)$row['rarity_label'];

        $isFootbillion = ($points === 100 || strtoupper($label) === 'FOOTBILLION');
        if ($isFootbillion) {
            if (empty($footbillionSeen[$qid])) {
                $footbillionSeen[$qid] = true;
                $points = 100;
                $label = 'FOOTBILLION';
            } else {
                $points = 85;
                $label = 'CULT HERO';
            }
        }

        $aliases = array_values(array_filter(array_map(
            static fn(string $s): string => trim($s),
            explode(',', (string)($row['aliases'] ?? ''))
        ), static fn(string $s): bool => $s !== ''));

        $vastauksetByQ[$qid][] = [
            'id'           => (int)$row['id'],
            'text'         => (string)$row['text'],
            'aliases'      => $aliases,
            'points'       => $points,
            'rarity_label' => $label,
        ];
    }

    foreach ($kysymykset as &$q) {
        $qid = (int)$q['id'];
        $q['id'] = $qid;
        $q['ottelu_nro'] = (int)$q['ottelu_nro'];
        $q['jarjestys'] = (int)$q['jarjestys'];
        $q['vastaukset'] = $vastauksetByQ[$qid] ?? [];
    }
    unset($q);

    echo json_encode([
        'ottelu_nro' => $otteluNro,
        'kysymykset' => $kysymykset,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode([
        'error' => 'Tietokantavirhe kysymyksiä haettaessa.',
    ], JSON_UNESCAPED_UNICODE);
}