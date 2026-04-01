<?php
header('Content-Type: application/json');
include("./db.php");

$id = $_POST['id'] ?? 0;
$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';
$message = $_POST['message'] ?? '';

$sql = "UPDATE submissions SET name=?, email=?, message=? WHERE id=?";
$pdo->prepare($sql)->execute([$name, $email, $message, $id]);

echo json_encode(['success' => true]);