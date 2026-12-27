<?php
header("Content-Type: application/json");
echo json_encode([
    "status"  => "ok",
    "version" => getenv("APP_VERSION") ?: "inconnue",
    "time"    => date(DATE_ATOM),
]);
