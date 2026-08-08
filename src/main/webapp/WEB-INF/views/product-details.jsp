<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.fashionstore.model.Product" %>
<%@ page import="com.fashionstore.model.ProductVariant" %>

<%
    Product product = (Product) request.getAttribute("product");
    List<ProductVariant> variants = (List<ProductVariant>) request.getAttribute("variants");
    List<Product> relatedProducts = (List<Product>) request.getAttribute("relatedProducts");
    Map<Integer, Double> relatedPrices = (Map<Integer, Double>) request.getAttribute("relatedPrices");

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

    double price = 0;

    if (variants != null && !variants.isEmpty()) {
        price = variants.get(0).getPrice();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Product Details</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/assets/css/product-details.css">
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

<main class="details-page">

    <section class="details-card">

        <div class="details-left">
            <img src="<%= imagePath %>"
                 alt="<%= product.getProductName() %>">
        </div>

        <div class="details-right">

            <p class="brand">Fashora</p>

            <h1><%= product.getProductName() %></h1>

            <h2>₹ <%= price %></h2>

            <h3>Description</h3>

            <p class="desc">
                <%= product.getDescription() %>
            </p>

            <h3>Available Sizes</h3>

            <form action="<%= request.getContextPath() %>/cart" method="post">

                <input type="hidden" name="action" value="add">

                <div class="size-row">

                    <%
                        if (variants != null && !variants.isEmpty()) {
                            for (ProductVariant variant : variants) {
                    %>

                    <label class="size-box">
                        <input type="radio"
                               name="variantId"
                               value="<%= variant.getVariantId() %>"
                               required>
                        <span><%= variant.getSize() %></span>
                    </label>

                    <%
                            }
                        }
                    %>

                </div>

                <p class="note">Select a size and quantity to continue</p>

                <div class="qty">
                    <label>Quantity</label>
                    <input type="number" name="quantity" value="1" min="1" required>
                </div>

                <div class="buttons">
                    <button type="submit" class="add-btn">Add to Cart</button>

                    <a href="<%= request.getContextPath() %>/products"
                       class="back-btn">
                        Back to Products
                    </a>
                </div>

            </form>

        </div>

    </section>

    <section class="related-section">

        <h2>Related Products</h2>

        <div class="related-grid">

            <%
                if (relatedProducts != null && !relatedProducts.isEmpty()) {
                    for (Product related : relatedProducts) {

                        String relatedImage = related.getImageUrl();

                        if (relatedImage == null || relatedImage.trim().isEmpty()) {
                            relatedImage = "default.jpg";
                        }

                        String relatedPath;

                        if (relatedImage.startsWith("assets/")) {
                            relatedPath = request.getContextPath() + "/" + relatedImage;
                        } else {
                            relatedPath = request.getContextPath() + "/assets/images/products/" + relatedImage;
                        }

                        Double relatedPrice = 0.0;

                        if (relatedPrices != null &&
                            relatedPrices.get(related.getProductId()) != null) {
                            relatedPrice = relatedPrices.get(related.getProductId());
                        }
            %>

            <a href="<%= request.getContextPath() %>/product-details?productId=<%= related.getProductId() %>"
               class="related-card">

                <img src="<%= relatedPath %>"
                     alt="<%= related.getProductName() %>">

                <div class="related-info">
                    <h3><%= related.getProductName() %></h3>

                    <p><%= related.getDescription() %></p>

                    <p class="related-price">
                        ₹ <%= relatedPrice %>
                    </p>

                    <span>View Details</span>
                </div>

            </a>

            <%
                    }
                }
            %>

        </div>

    </section>

</main>

</body>
</html>