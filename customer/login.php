
<?php

require_once "../config/database.php";
require_once "../includes/auth.php";

if (isset($_SESSION["user_id"])) {
    header("Location: ../index.php");
    exit;
}

$message = "";
$success = "";

if (isset($_GET["registered"])) {
    $success = "Registration successful! Please login.";
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $email = trim($_POST["email"]);
    $password = $_POST["password"];

    $stmt = $conn->prepare(
        "SELECT * FROM users
         WHERE email = ? AND role = 'customer'"
    );

    $stmt->execute([$email]);

    $user = $stmt->fetch();

    if ($user && password_verify(
        $password,
        $user["password"]
    )) {

        session_regenerate_id(true);

        $_SESSION["user_id"] = $user["id"];
        $_SESSION["user_name"] = $user["name"];
        $_SESSION["user_role"] = "customer";

        header("Location: ../index.php");
        exit;

    } else {

        $message = "Invalid email or password. Please try again.";

    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Customer Login | Elegance</title>

    <link rel="stylesheet" href="../assets/css/style.css">

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
    rel="stylesheet">

</head>

<body class="auth-body">

<div class="auth-wrapper">

    <!-- LEFT SIDE -->

    <div class="auth-visual login-visual">

        <a href="../index.php" class="auth-logo">
            ✦ ELEGANCE
        </a>

        <div class="auth-visual-content">

            <p>WELCOME BACK</p>

            <h1>
                Beauty Begins<br>
                With You.
            </h1>

            <p class="visual-description">
                Discover beautiful designs and find the
                perfect jewelry for every special moment.
                Make every occasion more memorable with Elegance.
            </p>

            <div class="visual-decoration">
                ✧ &nbsp; ✦ &nbsp; ◇
            </div>

        </div>

        <p class="visual-footer">
            ELEGANCE – ARTIFICIAL JEWELRY
        </p>

    </div>


    <!-- RIGHT SIDE -->

    <div class="auth-form-side">

        <a href="../index.php" class="back-home">
            ← Back to Home
        </a>

        <div class="auth-form-container">

            <div class="auth-heading">

                <span class="form-icon">✦</span>

                <p class="section-subtitle">YOUR ACCOUNT</p>

                <h2>Welcome Back!</h2>

                <p>
                    Login to explore our beautiful jewelry collection.
                </p>

            </div>


            <!-- SUCCESS MESSAGE -->

            <?php if ($success != ""): ?>

                <div class="success-message">
                    <?= htmlspecialchars($success) ?>
                </div>

            <?php endif; ?>


            <!-- ERROR MESSAGE -->

            <?php if ($message != ""): ?>

                <div class="error-message">
                    <?= htmlspecialchars($message) ?>
                </div>

            <?php endif; ?>


            <!-- LOGIN FORM -->

            <form method="POST" class="auth-form">

                <label>Email Address</label>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter your email address"
                    autocomplete="email"
                    required
                >

                <label>Password</label>

                <input
                    type="password"
                    name="password"
                    placeholder="Enter your password"
                    autocomplete="current-password"
                    required
                >

                <button type="submit" class="auth-submit">
                    Login to Your Account →
                </button>

            </form>


            <!-- REGISTER LINK -->

            <div class="auth-switch">

                Don't have an account?

                <a href="register.php">
                    Create Account
                </a>

            </div>


            <!-- ADMIN LINK -->

            <div class="auth-bottom">

                <a href="../admin/login.php">
                    Administrator Login
                </a>

            </div>

        </div>

    </div>

</div>

</body>
</html>
