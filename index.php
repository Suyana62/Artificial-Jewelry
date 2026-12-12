
<?php
session_start();
require_once "config/database.php";

$loggedIn = isset($_SESSION["user_id"]);
$userName = $_SESSION["user_name"] ?? "";
$userRole = $_SESSION["user_role"] ?? "";

$products = [];

try {
    $stmt = $conn->query(
        "SELECT * FROM products
         WHERE status = 'available' AND stock > 0
         ORDER BY created_at DESC LIMIT 8"
    );
    $products = $stmt->fetchAll();
} catch (PDOException $e) {
    $products = [];
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Elegance | Artificial Jewelry Shopping</title>

    <link rel="stylesheet" href="assets/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
          rel="stylesheet">
</head>

<body>

<!-- Announcement Bar -->
<div class="announcement">
    ✨ Discover Your Sparkle – Beautiful Jewelry, Beautiful You ✨
</div>

<!-- Navigation Bar -->
<header class="navbar">

    <a href="index.php" class="logo">
        <span class="logo-icon">✦</span>
        ELEGANCE
        <small>ARTIFICIAL JEWELRY</small>
    </a>

    <nav class="nav-links">
        <a href="index.php" class="active">Home</a>
        <a href="#collection">Shop Collection</a>
        <a href="#categories">Categories</a>
        <a href="#about">About Us</a>
        <a href="#contact">Contact</a>
    </nav>

    <div class="nav-actions">

        <?php if ($loggedIn): ?>

            <span class="welcome-text">
                Hello, <?= htmlspecialchars($userName) ?>
            </span>

            <?php if ($userRole === "customer"): ?>
                <a href="customer/logout.php" class="nav-login">
                    Logout
                </a>
            <?php elseif ($userRole === "admin"): ?>
                <a href="admin/dashboard.php" class="nav-login">
                    Dashboard
                </a>
            <?php endif; ?>

        <?php else: ?>

            <a href="customer/login.php" class="nav-login">
                Login
            </a>

            <a href="customer/register.php" class="nav-register">
                Register
            </a>

        <?php endif; ?>

    </div>

</header>

<section class="hero">
    <div class="hero-content">

        <p class="hero-small">
            THE BEAUTY OF EVERY DETAIL
        </p>

        <h1>
            Adorn Yourself<br>
            With <span>Elegance.</span>
        </h1>

        <p class="hero-description">
            Discover a beautiful collection of artificial jewelry
            designed to make every moment special.
            Find your perfect style with us.
        </p>

        <a href="#collection" class="primary-btn">
            Explore Collection →
        </a>

        <div class="hero-note">
            ✦ Beautiful Designs &nbsp; ✦ Affordable Prices
        </div>

    </div>
</section>

<!-- Benefits -->
<section class="benefits">

    <div class="benefit-item">
        <span>✧</span>
        <div>
            <h4>Beautiful Designs</h4>
            <p>Trendy jewelry collections</p>
        </div>
    </div>

    <div class="benefit-item">
        <span>♡</span>
        <div>
            <h4>Affordable Prices</h4>
            <p>Style within your budget</p>
        </div>
    </div>

    <div class="benefit-item">
        <span>✦</span>
        <div>
            <h4>Easy Shopping</h4>
            <p>Shop from anywhere</p>
        </div>
    </div>

    <div class="benefit-item">
        <span>◇</span>
        <div>
            <h4>Lovely Collections</h4>
            <p>Something for every occasion</p>
        </div>
    </div>

</section>

<!-- Categories -->
<section class="categories section-padding" id="categories">

    <div class="section-heading">
        <p class="section-subtitle">FIND YOUR STYLE</p>
        <h2>Shop By Category</h2>
        <p>Explore our beautiful jewelry collections.</p>
    </div>

    <div class="category-grid">

        <a href="#collection" class="category-card">
            <div class="category-image category-earrings">
                <span>✧</span>
            </div>
            <h3>Earrings</h3>
            <p>Elegant everyday styles</p>
        </a>

        <a href="#collection" class="category-card">
            <div class="category-image category-necklaces">
                <span>◇</span>
            </div>
            <h3>Necklaces</h3>
            <p>Beautiful statement pieces</p>
        </a>

        <a href="#collection" class="category-card">
            <div class="category-image category-rings">
                <span>○</span>
            </div>
            <h3>Rings</h3>
            <p>Small details, big beauty</p>
        </a>

        <a href="#collection" class="category-card">
            <div class="category-image category-bangles">
                <span>◎</span>
            </div>
            <h3>Bangles</h3>
            <p>Graceful finishing touches</p>
        </a>

    </div>

</section>

<!-- Product Collection -->
<section class="collection section-padding" id="collection">

    <div class="section-heading">
        <p class="section-subtitle">OUR FAVORITES</p>
        <h2>Featured Collection</h2>
        <p>Find something special for your next occasion.</p>
    </div>

    <div class="product-grid">

        <?php if (count($products) > 0): ?>

            <?php foreach ($products as $product): ?>

                <div class="product-card">

                    <div class="product-image">

                        <?php if (!empty($product["image"])): ?>

                            <?php
                            $imageName = basename($product["image"]);
                            ?>

                            <img
                                src="assets/images/<?= htmlspecialchars($imageName) ?>"
                                alt="<?= htmlspecialchars($product["product_name"]) ?>"
                                onerror="this.style.display='none';
                                this.nextElementSibling.style.display='flex';">

                            <div class="product-placeholder"
                                 style="display:none;">✧</div>

                        <?php else: ?>

                            <div class="product-placeholder">✧</div>

                        <?php endif; ?>

                        <span class="product-label">AVAILABLE</span>

                    </div>

                    <div class="product-info">

                        <h3>
                            <?= htmlspecialchars($product["product_name"]) ?>
                        </h3>

                        <p>
                            <?= htmlspecialchars($product["description"] ?? "") ?>
                        </p>

                        <div class="product-bottom">

                            <strong>
                                Rs. <?= number_format((float)$product["price"], 2) ?>
                            </strong>

                            <a href="customer/login.php"
                               class="product-btn">
                                View Details
                            </a>

                        </div>

                    </div>

                </div>

            <?php endforeach; ?>

        <?php else: ?>

            <div class="empty-products">
                <span>✧</span>
                <h3>Our collection is coming soon!</h3>
                <p>Beautiful jewelry designs will be available here.</p>
            </div>

        <?php endif; ?>

    </div>

</section>

<!-- About Section -->
<section class="about-section" id="about">

    <div class="about-decoration">✦</div>

    <div class="about-content">
        <p class="section-subtitle">A LITTLE ABOUT US</p>

        <h2>
            Every Piece Tells<br>
            A Beautiful Story.
        </h2>

        <p>
            At Elegance, we believe that every person deserves
            to feel beautiful and confident. Our artificial
            jewelry collection brings together attractive
            designs, lovely details and affordable fashion.
        </p>

        <a href="#collection" class="primary-btn">
            Discover Our Collection →
        </a>
    </div>

</section>

<!-- Footer -->
<footer class="footer" id="contact">

    <div class="footer-content">

        <div>
            <h2 class="footer-logo">✦ ELEGANCE</h2>
            <p>
                Bringing beauty, confidence and style
                to every special moment.
            </p>
        </div>

        <div>
            <h3>Quick Links</h3>
            <a href="index.php">Home</a>
            <a href="#collection">Collection</a>
            <a href="#about">About Us</a>
        </div>

        <div>
            <h3>My Account</h3>
            <a href="customer/login.php">Customer Login</a>
            <a href="customer/register.php">Create Account</a>
            <a href="admin/login.php">Admin Login</a>
        </div>

        <div>
            <h3>Contact</h3>
            <p>Artificial Jewelry Shopping</p>
            <p>Email: info@example.com</p>
        </div>

    </div>

    <div class="copyright">
        © 2026 Elegance Artificial Jewelry. All Rights Reserved.
        <p>Designed for Artificial Jewelry Shopping System.</p>
    </div>

</footer>

</body>
</html>
