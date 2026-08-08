<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    Double totalAmount = (Double) request.getAttribute("totalAmount");

    if (totalAmount == null) {
        totalAmount = 0.0;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Fashora | Checkout</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@600;700&family=Jost:wght@400;500;600;700;800&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    text-decoration:none;
}

html, body{
    height:100%;
}

body{
    font-family:'Jost',sans-serif;
    background:#f7f7f7;
    color:#111;
    overflow:hidden;
}

.site-header{
    height:90px;
    background:#10251b;
    padding:16px 6%;
    display:grid;
    grid-template-columns:240px 1fr auto;
    align-items:center;
    gap:34px;
    border-bottom:3px solid #2d2935;
}

.logo{
    font-size:62px;
    font-weight:700;
    color:#f5f0e8;
    font-family:'Cormorant Garamond',serif;
}

.category-text{
    display:flex;
    justify-content:center;
    gap:24px;
}

.category-text span{
    color:white;
    font-size:15px;
    font-weight:600;
}

.nav-links{
    display:flex;
    gap:22px;
}

.nav-links a{
    color:#f5e8d5;
    font-size:15px;
    font-weight:500;
}

.checkout-page{
    height:calc(100vh - 156px);
    max-width:1320px;
    margin:0 auto;
    padding:22px 28px 16px;
}

.checkout-page h1{
    font-size:42px;
    font-weight:800;
    margin-bottom:18px;
}

.checkout-layout{
    display:grid;
    grid-template-columns:minmax(0, 1fr) 360px;
    gap:34px;
    align-items:start;
}

.checkout-card{
    background:white;
    border-radius:24px;
    padding:24px 28px;
    box-shadow:0 14px 35px rgba(0,0,0,0.08);
}

.form-group{
    margin-bottom:14px;
}

.form-group label{
    display:block;
    font-size:13px;
    font-weight:800;
    color:#123d2f;
    margin-bottom:6px;
}

.form-group textarea{
    width:100%;
    height:80px;
    border:1px solid #d8d8d8;
    border-radius:10px;
    padding:12px;
    resize:none;
    outline:none;
    font-size:13px;
    font-family:'Jost',sans-serif;
    background:white;
    color:#111;
}

.form-group input[type="text"]{
    width:100%;
    height:40px;
    border:1px solid #d8d8d8;
    border-radius:10px;
    padding:0 12px;
    outline:none;
    font-size:13px;
    font-family:'Jost',sans-serif;
    background:white;
    color:#111;
}

.payment-options{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:20px;
}

.payment-card{
    height:72px;
    border:1px solid #d8d8d8;
    border-radius:14px;
    background:white;
    cursor:pointer;
    display:flex;
    justify-content:center;
    align-items:center;
}

.payment-inner{
    width:100%;
    height:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    gap:12px;
}

.payment-inner span{
    font-size:18px;
    font-weight:700;
    color:#111;
}

.payment-inner input[type="radio"]{
    width:18px;
    height:18px;
    accent-color:#1f5546;
    cursor:pointer;
}

.place-order-btn{
    width:100%;
    height:44px;
    border:none;
    border-radius:8px;
    background:#1f5546;
    color:white;
    font-size:14px;
    font-weight:800;
    cursor:pointer;
}

.order-summary{
    background:white;
    border-radius:24px;
    padding:28px;
    box-shadow:0 14px 35px rgba(0,0,0,0.08);
}

.order-summary h2{
    font-size:30px;
    font-weight:800;
    margin-bottom:24px;
}

.summary-row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    font-size:20px;
    color:#333;
    margin-bottom:18px;
}

.summary-line{
    height:2px;
    background:#ddd;
    margin:24px 0;
}

.summary-total{
    display:flex;
    justify-content:space-between;
    align-items:center;
    font-size:28px;
    font-weight:800;
}

.footer{
    height:66px;
    background:#090909;
    color:#f5f0e8;
    text-align:center;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    line-height:1.1;
}

.footer h3{
    font-size:18px;
    font-weight:800;
    letter-spacing:1px;
}

.footer p{
    font-size:11px;
    color:#d7cdc0;
}
</style>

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

<main class="checkout-page">

    <h1>Checkout</h1>

    <section class="checkout-layout">

        <div class="checkout-card">

            <form action="<%= request.getContextPath() %>/place-order" method="post">

                <div class="form-group">
                    <label>Delivery Address</label>
                    <textarea name="address" placeholder="Enter full delivery address" required></textarea>
                </div>

                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="phone" placeholder="Enter phone number" required>
                </div>

                <div class="form-group">
                    <label>Payment Method</label>

                    <div class="payment-options">

                        <label class="payment-card">
                            <div class="payment-inner">
                                <span>Cash On Delivery</span>
                                <input type="radio" name="paymentMethod" value="COD" checked>
                            </div>
                        </label>

                        <label class="payment-card">
                            <div class="payment-inner">
                                <span>UPI Payment</span>
                                <input type="radio" name="paymentMethod" value="UPI">
                            </div>
                        </label>

                    </div>
                </div>

                <button type="submit" class="place-order-btn">
                    Place Order
                </button>

            </form>

        </div>

        <aside class="order-summary">

            <h2>Order Summary</h2>

            <div class="summary-row">
                <span>Items Total</span>
                <span>₹<%= totalAmount %></span>
            </div>

            <div class="summary-row">
                <span>Delivery</span>
                <span>Free</span>
            </div>

            <div class="summary-line"></div>

            <div class="summary-total">
                <span>Total</span>
                <span>₹<%= totalAmount %></span>
            </div>

        </aside>

    </section>

</main>

<footer class="footer">
    <h3>FASHORA</h3>
    <p>Premium fashion collections for modern lifestyle.</p>
    <p>© 2026 All Rights Reserved</p>
</footer>

</body>
</html>