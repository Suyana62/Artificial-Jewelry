
<?php

require_once "../config/database.php";
require_once "../includes/auth.php";

if (isset($_SESSION["user_id"])) {
    header("Location: ../index.php");
    exit;
}

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name = trim($_POST["name"]);
    $email = trim($_POST["email"]);
    $phone = trim($_POST["phone"]);
    $address = trim($_POST["address"]);
    $password = $_POST["password"];
    $confirm_password = $_POST["confirm_password"];

    if (
        $name == "" ||
        $email == "" ||
        $password == "" ||
        $confirm_password == ""
    ) {

        $message = "Please fill all required fields.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $message = "Please enter a valid email address.";

    } elseif (strlen($password) < 8) {

        $message = "Password must contain at least 8 characters.";

    } elseif ($password !== $confirm_password) {

        $message = "Passwords do not match.";

    } else {

        $check = $conn->prepare(
            "SELECT id FROM users WHERE email = ?"
        );

        $check->execute([$email]);

        if ($check->fetch()) {

            $message = "This email is already registered.";

        } else {

            $hashed_password = password_hash(
                $password,
                PASSWORD_DEFAULT
            );

            $stmt = $conn->prepare(
                "INSERT INTO users
                (name, email, phone, address, password, role)
                VALUES (?, ?, ?, ?, ?, 'customer')"
            );

            $stmt->execute([
                $name,
                $email,
                $phone,
                $address,
                $hashed_password
            ]);

            header("Location: login.php?registered=1");
            exit;

        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Create Account | Elegance</title>

    <link rel="stylesheet" href="../assets/css/style.css">

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
          rel="stylesheet">

</head>

<body class="auth-body">

<div class="auth-wrapper register-wrapper">

    <!-- Left Side -->
    <div class="auth-visual register-visual">

        <a href="../index.php" class="auth-logo">
            ✦ ELEGANCE
        </a>

        <div class="auth-visual-content">

            <p>JOIN OUR COLLECTION</p>

            <h1>
                Your Beauty.<br>
                Your Style.<br>
                Your Elegance.
            </h1>

            <p class="visual-description">
                Create your account and discover
                beautiful artificial jewelry
                for every occasion.
            </p>

            <div class="visual-decoration">
                ✧ &nbsp; ✦ &nbsp; ◇
            </div>

        </div>

        <p class="visual-footer">
            MAKE EVERY MOMENT BEAUTIFUL
        </p>

    </div>

    <!-- Right Side -->
    <div class="auth-form-side register-form-side">

        <a href="../index.php" class="back-home">
            ← Back to Home
        </a>

        <div class="auth-form-container register-container">

            <div class="auth-heading">

                <span class="form-icon">✦</span>

                <p class="section-subtitle">JOIN ELEGANCE</p>

                <h2>Create Account</h2>

                <p>
                    Register now and start your shopping journey.
                </p>

            </div>

            <?php if ($message != ""): ?>

                <div class="error-message">
                    <?= htmlspecialchars($message) ?>
                </div>

            <?php endif; ?>

            <form method="POST" class="auth-form">

                <div class="form-row">

                    <div>
                        <label>Full Name *</label>

                        <input
                            type="text"
                            name="name"
                            placeholder="Your full name"
                            value="<?= htmlspecialchars($_POST["name"] ?? "") ?>"
                            required>
                    </div>

                    <div>
                        <label>Phone Number</label>

                        <input
                            type="tel"
                            name="phone"
                            placeholder="Your phone number"
                            value="<?= htmlspecialchars($_POST["phone"] ?? "") ?>">
                    </div>

                </div>

                <label>Email Address *</label>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter your email"
                    value="<?= htmlspecialchars($_POST["email"] ?? "") ?>"
                    required>

                <label>Address</label>

                <textarea
                    name="address"
                    placeholder="Enter your full address"
                    rows="2"><?= htmlspecialchars($_POST["address"] ?? "") ?></textarea>

                <div class="form-row">

                    <div>
                        <label>Password *</label>

                        <input
                            type="password"
                            name="password"
                            placeholder="Minimum 8 characters"
                            minlength="8"
                            required>
                    </div>

                    <div>
                        <label>Confirm Password *</label>

                        <input
                            type="password"
                            name="confirm_password"
                            placeholder="Confirm password"
                            minlength="8"
                            required>
                    </div>

                </div>

                <button type="submit" class="auth-submit">
                    Create My Account →
                </button>

            </form>

            <div class="auth-switch">
                Already have an account?

                <a href="login.php">
                    Login Here
                </a>
            </div>

        </div>

    </div>

</div>

</body>
</html>
