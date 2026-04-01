<?php
header('Content-Type: application/json');
include("./db.php");

$id = $_POST['id'] ?? 0;

$sql = "DELETE FROM submissions WHERE id=?";
$pdo->prepare($sql)->execute([$id]);

echo json_encode(['success' => true]);