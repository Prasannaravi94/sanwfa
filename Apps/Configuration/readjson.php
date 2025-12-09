<?php
header('Content-Type: application/json');
$jsonFile = '../ConfigAPP.json';

if (!file_exists($jsonFile)) {
    http_response_code(404);
    echo json_encode(["error" => "JSON file not found"]);
    exit;
}

$jsonData = file_get_contents($jsonFile);
$data = json_decode($jsonData, true);

if (json_last_error() !== JSON_ERROR_NONE) {
    http_response_code(500);
    echo json_encode(["error" => "Invalid JSON format"]);
    exit;
}

echo json_encode($data, JSON_PRETTY_PRINT);
?>