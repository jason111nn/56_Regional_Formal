<?php
header('Content-Type: application/json');
include("./db.php");

$title = $_POST['title'] ?? '';
$title_en = $_POST['title_en'] ?? '';

if (isset($_FILES['image']) && $_FILES['image']['error'] === 0) {
    $file = $_FILES['image'];
    $ext = pathinfo($file['name'], PATHINFO_EXTENSION);
    $filename = time() . "_" . rand(100, 999) . "." . $ext;

    $uploadPath = "../media/" . $filename;
    $dbPath = "./media/" . $filename;

    if (move_uploaded_file($file['tmp_name'], $uploadPath)) {
        $sql = "INSERT INTO areas (title, title_en, image) VALUES (?, ?, ?)";
        $pdo->prepare($sql)->execute([$title, $title_en, $dbPath]);
        echo json_encode(['success' => true]);
    } else {
        echo json_encode(['success' => false, 'message' => '圖片儲存失敗']);
    }
} else {
    echo json_encode(['success' => false, 'message' => '缺少圖片']);
}