
<?php

require_once "../config/database.php";

$name = "System Administrator";
$email = "admin@gmail.com";
$password = "Admin@12345";

$check = $conn->prepare(
    "SELECT id FROM users WHERE email = ?"
);

$check->execute([$email]);

if ($check->fetch()) {

    exit("Admin account already exists.");

}

$hashed_password = password_hash(
    $password,
    PASSWORD_DEFAULT
);

$stmt = $conn->prepare(
    "INSERT INTO users
    (name, email, password, role)
    VALUES (?, ?, ?, 'admin')"
);

$stmt->execute([
    $name,
    $email,
    $hashed_password
]);

echo "Admin account created successfully!";

?>
