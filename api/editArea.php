<?php
header('Content-Type: application/json');
include("./db.php");

$id = $_POST['id'] ?? 0;
$title = $_POST['title'] ?? '';
$title_en = $_POST['title_en'] ?? '';

if (isset($_FILES['image']) && $_FILES['image']['error'] === 0) {
    $ext = pathinfo($_FILES['image']['name'], PATHINFO_EXTENSION);
    $filename = time() . "_" . rand(100, 999) . "." . $ext;

    $uploadPath = "../media/" . $filename;
    $dbPath = "./media/" . $filename;

    move_uploaded_file($_FILES['image']['tmp_name'], $uploadPath);
    $sql = "UPDATE areas SET title=?, title_en=?, image=? WHERE id=?";
    $pdo->prepare($sql)->execute([$title, $title_en, $dbPath, $id]);

} else {
    $sql = "UPDATE areas SET title=?, title_en=? WHERE id=?";
    $pdo->prepare($sql)->execute([$title, $title_en, $id]);
}

echo json_encode(['success' => true]);