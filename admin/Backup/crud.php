<?php
session_start();

if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

$db_host = 'localhost';
$db_user = 'root';
$db_pass = '';
$db_name = 'crud_app';

$conn = mysqli_connect($db_host, $db_user, $db_pass, $db_name);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

// Proses pengolahan data (CRUD) akan ditempatkan di sini

?>

<!DOCTYPE html>
<html>
<head>
    <title>CRUD</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        .container {
            width: 800px;
            margin: 0 auto;
            margin-top: 50px;
        }

        .container a {
            text-decoration: none;
            padding: 5px 10px;
            background-color: #f1f1f1;
            color: #333;
        }

        .container a:hover {
            background-color: #333;
            color: #fff;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Welcome, <?php echo $_SESSION['username']; ?></h2>
        <a href="logout.php">Logout</a>
        
        <!-- Tambahkan formulir dan tampilan data CRUD di sini -->
        
    </div>
</body>
</html>
