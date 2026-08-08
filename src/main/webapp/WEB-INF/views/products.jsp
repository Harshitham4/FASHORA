<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.fashionstore.model.Product" %>
<%@ page import="com.fashionstore.model.Category" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Products</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/assets/css/products.css">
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

<main class="products-page">

    <aside class="filters-panel">

        <h2>Filters</h2>

        <form action="<%= request.getContextPath() %>/products"
              method="get">

            <div class="filter-group">
                <label>Search</label>

                <input type="text"
                       name="keyword"
                       placeholder="Search products...">
            </div>

            <div class="filter-group">

                <label>Category</label>

                <select name="categoryId">

                    <option value="">All Categories</option>

                    <%
                        List<Category> categories =
                            (List<Category>) request.getAttribute("categories");

                        if (categories != null) {

                            for (Category category : categories) {
                    %>

                    <option value="<%= category.getCategoryId() %>">
                        <%= category.getCategoryName() %>
                    </option>

                    <%
                            }
                        }
                    %>

                </select>

            </div>

            <div class="size-row">

                <div class="filter-group">
                    <label>Min Size</label>

                    <input type="text"
                           name="minSize"
                           placeholder="S">
                </div>

                <div class="filter-group">
                    <label>Max Size</label>

                    <input type="text"
                           name="maxSize"
                           placeholder="XL">
                </div>

            </div>

            <div class="filter-group">

                <label>Sort By</label>

                <select name="sort">

                    <option value="">Default</option>
                    <option value="priceLow">Price: Low to High</option>
                    <option value="priceHigh">Price: High to Low</option>
                    <option value="nameAsc">Name: A to Z</option>

                </select>

            </div>

            <div class="filter-actions">

                <button type="submit">
                    Apply Filters
                </button>

                <a href="<%= request.getContextPath() %>/products">
                    Clear
                </a>

            </div>

        </form>

    </aside>

    <section class="products-section">

        <div class="products-header">

            <h1>Products</h1>

            <%
                List<Product> products =
                    (List<Product>) request.getAttribute("products");

                int count =
                    products != null ? products.size() : 0;

                Map<Integer, Double> productPrices =
                    (Map<Integer, Double>) request.getAttribute("productPrices");
            %>

            <span>
                <%= count %> item(s) found
            </span>

        </div>

        <div class="product-grid">

            <%
                if (products != null && !products.isEmpty()) {

                    for (Product product : products) {

                        String imageUrl = product.getImageUrl();

                        if (imageUrl == null ||
                            imageUrl.trim().isEmpty()) {

                            imageUrl = "default.jpg";
                        }

                        String imagePath;

                        if (imageUrl.startsWith("assets/")) {

                            imagePath =
                                request.getContextPath() + "/" + imageUrl;

                        } else {

                            imagePath =
                                request.getContextPath()
                                + "/assets/images/products/"
                                + imageUrl;
                        }

                        Double price =
                            productPrices.get(product.getProductId());

                        if (price == null) {
                            price = 0.0;
                        }
            %>

            <div class="product-card">

                <div class="product-image">

                    <img src="<%= imagePath %>"
                         alt="<%= product.getProductName() %>">

                </div>

                <div class="product-info">

                    <h3>
                        <%= product.getProductName() %>
                    </h3>

                    <p>
                        <%= product.getDescription() %>
                    </p>

                    <p class="product-price">
                        ₹ <%= price %>
                    </p>

                    <a href="<%= request.getContextPath() %>/product-details?productId=<%= product.getProductId() %>"
                       class="view-btn">

                        View Details

                    </a>

                </div>

            </div>

            <%
                    }

                } else {
            %>

            <p class="empty-message">
                No products found.
            </p>

            <%
                }
            %>

        </div>

    </section>

</main>

</body>
</html>