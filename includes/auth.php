
<?php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

function requireLogin($role = null) {

    if (!isset($_SESSION["user_id"])) {

        header("Location: " .
            ($role === "admin"
                ? "../admin/login.php"
                : "../customer/login.php"));

        exit;
    }

    if (
        $role !== null &&
        ($_SESSION["user_role"] ?? "") !== $role
    ) {

        http_response_code(403);
        exit("Access denied.");
    }
}

?>
