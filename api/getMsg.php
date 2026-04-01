<?php
header('Content-Type: application/json');
include("./db.php");

$sql = "SELECT * FROM submissions ORDER BY id DESC";
$stmt = $pdo->query($sql);
echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));