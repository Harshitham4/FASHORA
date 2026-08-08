<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashSet" %>
<%@ page import="java.util.Set" %>
<%@ page import="com.fashionstore.model.CartItem" %>
<%@ page import="com.fashionstore.model.Product" %>
<%@ page import="com.fashionstore.model.ProductVariant" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Cart</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/cart.css">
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

<main class="cart-page">

    <h1>Shopping Cart</h1>

    <%
        List<CartItem> cartItems =
            (List<CartItem>) request.getAttribute("cartItems");

        Map<Integer, Product> productMap =
            (Map<Integer, Product>) request.getAttribute("productMap");

        Map<Integer, ProductVariant> variantMap =
            (Map<Integer, ProductVariant>) request.getAttribute("variantMap");

        Double totalAmount =
            (Double) request.getAttribute("totalAmount");

        if (totalAmount == null) {
            totalAmount = 0.0;
        }

        Set<Integer> displayedVariants = new HashSet<>();
    %>

    <div class="cart-layout">

        <section class="cart-items">

            <%
                if (cartItems != null && !cartItems.isEmpty()) {

                    for (CartItem item : cartItems) {

                        int variantId = item.getVariantId();

                        if (displayedVariants.contains(variantId)) {
                            continue;
                        }

                        Product product = productMap.get(variantId);
                        ProductVariant variant = variantMap.get(variantId);

                        if (product == null || variant == null) {
                            continue;
                        }

                        displayedVariants.add(variantId);

                        String imageUrl = product.getImageUrl();

                        if (imageUrl == null || imageUrl.trim().isEmpty()) {
                            imageUrl = "default.jpg";
                        }

                        String imagePath;

                        if (imageUrl.startsWith("assets/")) {
                            imagePath = request.getContextPath() + "/" + imageUrl;
                        } else {
                            imagePath = request.getContextPath() + "/assets/images/products/" + imageUrl;
                        }
            %>

            <div class="cart-item-card">

                <div class="cart-product-image">
                    <img src="<%= imagePath %>" alt="<%= product.getProductName() %>">
                </div>

                <div class="cart-product-info">
                    <h2><%= product.getProductName() %></h2>
                    <p><%= variant.getSize() %></p>
                    <h3>₹<%= variant.getPrice() %></h3>
                </div>

                <div class="cart-actions">

                    <form action="<%= request.getContextPath() %>/cart"
                          method="post"
                          class="update-form">

                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">

                        <input type="number"
                               name="quantity"
                               value="<%= item.getQuantity() %>"
                               min="1">

                        <button type="submit">Update</button>

                    </form>

                    <form action="<%= request.getContextPath() %>/cart"
                          method="post">

                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="cartItemId" value="<%= item.getCartItemId() %>">

                        <button type="submit" class="remove-btn">Remove</button>

                    </form>

                </div>

            </div>

            <%
                    }

                } else {
            %>

            <div class="empty-cart">
                <h2>Your cart is empty</h2>
                <a href="<%= request.getContextPath() %>/products">Continue Shopping</a>
            </div>

            <%
                }
            %>

        </section>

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

            <a href="<%= request.getContextPath() %>/checkout" class="checkout-btn">
                Proceed to Checkout
            </a>

        </aside>

    </div>

</main>

<footer class="footer">
    <h3>FASHORA</h3>
    <p>Premium fashion collections for modern lifestyle.</p>
    <p>© 2026 All Rights Reserved</p>
</footer>

</body>
</html>