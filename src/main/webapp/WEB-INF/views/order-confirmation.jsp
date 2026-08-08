<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    String paymentMethod = (String) session.getAttribute("orderPaymentMethod");
    String status = (String) session.getAttribute("orderStatus");
    Double totalAmount = (Double) session.getAttribute("orderTotalAmount");
    String address = (String) session.getAttribute("orderAddress");
    String phone = (String) session.getAttribute("orderPhone");

    if (paymentMethod == null) {
        paymentMethod = "COD";
    }

    if (status == null) {
        status = "Placed";
    }

    if (totalAmount == null) {
        totalAmount = 0.0;
    }

    if (address == null) {
        address = "";
    }

    if (phone == null) {
        phone = "";
    }
    
    String userName = (String) session.getAttribute("orderUserName");

    if (userName == null) {
        userName = "";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fashora | Order Confirmation</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/order-confirmation.css">
</head>

<body>

<main class="confirmation-page">

    <section class="confirmation-card">

        <div class="success-icon">✓</div>

        <h1>Order Placed Successfully</h1>

        <p class="subtitle">Your order has been placed successfully.</p>

        <div class="details-box">

            <div class="detail-row">
                <span>Payment Method</span>
                <strong><%= paymentMethod %></strong>
            </div>

            <div class="detail-row">
                <span>Status</span>
                <strong class="status"><%= status %></strong>
            </div>

            <div class="detail-row total-row">
                <span>Total Amount</span>
                <strong>Rs. <%= totalAmount %></strong>
            </div>

        </div>

        <div class="delivery-box">

            <h2>Delivery Details</h2>

            <p><%= userName %></p>
			<p><%= phone %></p>
			<p><%= address %></p>

        </div>

        <a href="<%= request.getContextPath() %>/products" class="orders-btn">
    		Continue Shopping
		</a>

    </section>

</main>

</body>
</html>