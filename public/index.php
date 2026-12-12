<?php

declare(strict_types=1);

date_default_timezone_set('Africa/Kinshasa');
$path = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';

if ($path === '/health' || $path === '/health/') {
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store');
    http_response_code(200);
    echo json_encode([
        'application' => 'CZoo QR',
        'status' => 'ok',
        'environment' => getenv('APP_ENV') ?: 'local',
        'timestamp' => (new DateTimeImmutable())->format(DATE_ATOM),
    ], JSON_UNESCAPED_SLASHES | JSON_THROW_ON_ERROR);
    exit;
}

header('Content-Type: text/html; charset=utf-8');
header('X-Content-Type-Options: nosniff');
header('Referrer-Policy: strict-origin-when-cross-origin');
?>
<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#0f6b3a"><title>CZoo QR — CCCZ</title>
<style>
:root{font-family:system-ui,sans-serif;color-scheme:light}body{margin:0;min-height:100vh;display:grid;place-items:center;background:#f4f6f4;color:#17231c}main{width:min(92vw,680px);padding:2.5rem;background:#fff;border-radius:18px;box-shadow:0 12px 36px #10271912}.mark{color:#0f6b3a;font-weight:800;letter-spacing:.08em}p{line-height:1.6;color:#526057}.status{display:inline-block;margin-top:1rem;padding:.45rem .75rem;border-radius:999px;background:#e7f4eb;color:#145b32;font-size:.85rem}
</style></head>
<body><main><div class="mark">CENTRE CULTUREL CONGOLAIS « LE ZOO »</div><h1>CZoo QR</h1><p>Gestion des événements, inscriptions, invitations et contrôle d'accès par QR code.</p><span class="status">Socle technique initialisé</span></main></body></html>
