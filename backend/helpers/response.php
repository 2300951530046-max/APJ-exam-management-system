<?php

function jsonResponse(mixed $data, int $status = 200): void {
    http_response_code($status);
    header('Content-Type: application/json');
    $json = json_encode(toCamel($data));
    if ($json === false) {
        http_response_code(500);
        echo json_encode(['error' => 'Response encoding failed: ' . json_last_error_msg()]);
    } else {
        echo $json;
    }
    exit();
}

function errorResponse(string $message, int $status = 400): void {
    http_response_code($status);
    header('Content-Type: application/json');
    echo json_encode(['error' => $message]);
    exit();
}

function getBody(): array {
    $raw = file_get_contents('php://input');
    if (!$raw) return [];
    $decoded = json_decode($raw, true);
    if (json_last_error() !== JSON_ERROR_NONE) return [];
    return is_array($decoded) ? $decoded : [];
}

function getQuery(): array {
    return $_GET;
}

/**
 * Convert snake_case array keys to camelCase recursively.
 */
function toCamel(mixed $data): mixed {
    if (!is_array($data)) return $data;

    // Detect sequential (indexed) array — PHP 8.0 safe (array_is_list requires 8.1)
    $keys = array_keys($data);
    $isSequential = ($keys === array_keys($keys));

    if ($isSequential) {
        return array_map('toCamel', $data);
    }

    $result = [];
    foreach ($data as $key => $value) {
        $camel = lcfirst(str_replace('_', '', ucwords((string)$key, '_')));
        $result[$camel] = toCamel($value);
    }
    return $result;
}
