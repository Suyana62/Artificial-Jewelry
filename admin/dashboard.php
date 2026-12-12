
<?php

require_once "../config/database.php";
require_once "../includes/auth.php";

requireLogin("admin");

// Count total customers
$customers = $conn->query(
    "SELECT COUNT(*) FROM users
     WHERE role = 'customer'"
)->fetchColumn();

// Count products
$products = $conn->query(
    "SELECT COUNT(*) FROM products"
)->fetchColumn();

// Count orders
$orders = $conn->query(
    "SELECT COUNT(*) FROM orders"
)->fetchColumn();

// Calculate total sales
$sales = $conn->query(
    "SELECT COALESCE(SUM(total_amount), 0)
     FROM orders
     WHERE order_status != 'Cancelled'"
)->fetchColumn();

?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>

<body>

<h1>Admin Dashboard</h1>

<h3>Welcome,
    <?= htmlspecialchars($_SESSION["user_name"]) ?>
</h3>

<div class="dashboard">

    <div class="card">
        <h3>Total Customers</h3>
        <h2><?= $customers ?></h2>
    </div>

    <div class="card">
        <h3>Total Products</h3>
        <h2><?= $products ?></h2>
    </div>

    <div class="card">
        <h3>Total Orders</h3>
        <h2><?= $orders ?></h2>
    </div>

    <div class="card">
        <h3>Total Sales</h3>
        <h2>Rs. <?= number_format($sales, 2) ?></h2>
    </div>

</div>

<nav>
    <a href="products.php">Manage Products</a>
    <a href="categories.php">Manage Categories</a>
    <a href="customers.php">Manage Customers</a>
    <a href="orders.php">Manage Orders</a>
    <a href="logout.php">Logout</a>
</nav>

</body>
</html>
