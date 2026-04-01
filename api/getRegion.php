<?php
include "db.php";
$rows = $pdo->query("SELECT * FROM regions")->fetchAll();
echo json_encode($rows);