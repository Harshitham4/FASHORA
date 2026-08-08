<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Login</title>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/assets/css/auth.css">
</head>

<body>

<header class="auth-header">
    <div class="auth-logo">Fashora</div>

    <nav class="auth-categories">
        <span>Men</span>
        <span>Women</span>
        <span>Footwear</span>
        <span>Watches</span>
        <span>Accessories</span>
    </nav>

    <nav class="auth-nav">
        <a href="<%= request.getContextPath() %>/home">Home</a>
        <a href="<%= request.getContextPath() %>/products">Products</a>
        <a href="<%= request.getContextPath() %>/cart">Cart</a>
        <a href="<%= request.getContextPath() %>/login">Login</a>
    </nav>
</header>

<main class="auth-main">

    <section class="auth-card login-card">

        <h1>Welcome Back</h1>
        <p>Login to continue shopping.</p>

        <form action="<%= request.getContextPath() %>/login" method="post">

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>

            <button type="submit" class="auth-btn">Login</button>

        </form>

        <div class="auth-switch">
            Don't have an account?
            <a href="<%= request.getContextPath() %>/register">Register</a>
        </div>

    </section>

</main>


</body>
</html>