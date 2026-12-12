
<?php
require_once "../config/database.php";
require_once "../includes/auth.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $email = trim($_POST["email"]);
    $password = $_POST["password"];

    $stmt = $conn->prepare(
        "SELECT * FROM users
         WHERE email = ? AND role = 'admin'"
    );

    $stmt->execute([$email]);

    $admin = $stmt->fetch();

    if ($admin && password_verify(
        $password,
        $admin["password"]
    )) {

        session_regenerate_id(true);

        $_SESSION["user_id"] = $admin["id"];
        $_SESSION["user_name"] = $admin["name"];
        $_SESSION["user_role"] = "admin";

        header("Location: dashboard.php");
        exit;

    } else {

        $message = "Invalid admin email or password.";

    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>

<body>

<div class="form-container">

    <h2>Administrator Login</h2>

    <?php if ($message != ""): ?>
        <p style="color:red;">
            <?= htmlspecialchars($message) ?>
        </p>
    <?php endif; ?>

    <form method="POST">

        <label>Admin Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Admin Login</button>

    </form>

</div>

</body>
</html>
