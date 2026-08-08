<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Home</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/home.css">
</head>

<body>

<header class="site-header">
    <div class="logo">Fashora</div>

    <nav class="category-text">
        <span>Men</span>
        <span>Women</span>
        <span>Footwear</span>
        <span>Watches</span>
        <span>Accessories</span>
    </nav>

    <nav class="nav-links">
        <a href="<%= request.getContextPath() %>/home">Home</a>
        <a href="<%= request.getContextPath() %>/products">Products</a>
        <a href="<%= request.getContextPath() %>/cart">Cart</a>
        <a href="<%= request.getContextPath() %>/login">Login</a>
    </nav>
</header>

<section class="home-hero">

    <div class="hero-content">
        <h1>Discover Your Fashion Style</h1>

        <p>
            Explore premium fashion collections designed
            for elegance, comfort and everyday confidence.
        </p>

        <a href="<%= request.getContextPath() %>/products"
           class="btn-primary">
            Shop Products
        </a>
    </div>

    <div class="hero-image">
        <div class="image-text">
            <h2>Elegance in Every Look</h2>
            <p>Curated styles for your modern lifestyle.</p>
        </div>
    </div>

</section>

<footer class="footer">
    <h3>FASHORA</h3>
    <p>Premium fashion collections for modern lifestyle.</p>
    <p>© 2026 All Rights Reserved</p>
</footer>

</body>
</html>