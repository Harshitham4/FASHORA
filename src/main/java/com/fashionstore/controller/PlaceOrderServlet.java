package com.fashionstore.controller;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.ProductVariantDAOImpl;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CartDAO cartDAO = new CartDAOImpl();
    private final ProductVariantDAO variantDAO = new ProductVariantDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String paymentMethod = request.getParameter("paymentMethod");
        
        if ("COD".equals(paymentMethod)) {
            paymentMethod = "Cash On Delivery";
        } else if ("UPI".equals(paymentMethod)) {
            paymentMethod = "UPI Payment";
        }

        session.setAttribute("orderUserName", user.getName());

        List<CartItem> cartItems = cartDAO.getCartItems(user.getUserId());

        double totalAmount = 0;
        Set<Integer> countedVariants = new HashSet<>();

        if (cartItems != null) {
            for (CartItem item : cartItems) {

                int variantId = item.getVariantId();

                if (countedVariants.contains(variantId)) {
                    continue;
                }

                ProductVariant variant = variantDAO.getVariantById(variantId);

                if (variant != null) {
                    totalAmount += variant.getPrice() * item.getQuantity();
                    countedVariants.add(variantId);
                }
            }
        }

        session.setAttribute("orderPaymentMethod", paymentMethod);
        session.setAttribute("orderStatus", "Placed");
        session.setAttribute("orderTotalAmount", totalAmount);
        session.setAttribute("orderAddress", address);
        session.setAttribute("orderPhone", phone);

        cartDAO.clearCart(user.getUserId());

        response.sendRedirect(request.getContextPath() + "/order-success");
    }
}