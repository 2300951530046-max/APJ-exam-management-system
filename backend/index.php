<?php
// Suppress PHP error display — errors must never corrupt JSON responses
ini_set('display_errors', '0');
ini_set('display_startup_errors', '0');
error_reporting(E_ALL);

// Global exception handler — returns JSON instead of HTML 500 page
set_exception_handler(function (Throwable $e) {
    if (!headers_sent()) {
        http_response_code(500);
        header('Content-Type: application/json');
    }
    error_log('Uncaught exception: ' . $e->getMessage() . ' in ' . $e->getFile() . ':' . $e->getLine());
    echo json_encode(['error' => 'Internal server error', 'detail' => $e->getMessage()]);
    exit();
});

// Global fatal error handler
register_shutdown_function(function () {
    $err = error_get_last();
    if ($err && in_array($err['type'], [E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR])) {
        if (!headers_sent()) {
            http_response_code(500);
            header('Content-Type: application/json');
        }
        error_log('Fatal PHP error: ' . $err['message'] . ' in ' . $err['file'] . ':' . $err['line']);
        echo json_encode(['error' => 'Internal server error', 'detail' => $err['message']]);
    }
});

// Entry point - all requests routed through here
require_once __DIR__ . '/config/cors.php';
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/router.php';

$router = new Router();
$router->dispatch();
