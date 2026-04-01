<?php
include "db.php";
$sql = "SELECT id, title, title_en, image FROM areas";
echo json_encode($pdo->query($sql)->fetchAll());
