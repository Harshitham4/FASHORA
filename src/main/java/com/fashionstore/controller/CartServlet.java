package com.fashionstore.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.dao.impl.ProductVariantDAOImpl;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CartDAO cartDAO = new CartDAOImpl();
    private final ProductDAO productDAO = new ProductDAOImpl();
    private final ProductVariantDAO variantDAO = new ProductVariantDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        List<CartItem> cartItems = cartDAO.getCartItems(user.getUserId());

        Map<Integer, Product> productMap = new HashMap<>();
        Map<Integer, ProductVariant> variantMap = new HashMap<>();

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
                    Product product = productDAO.getProductById(variant.getProductId());

                    variantMap.put(variantId, variant);

                    if (product != null) {
                        productMap.put(variantId, product);
                    }

                    totalAmount += variant.getPrice() * item.getQuantity();
                    countedVariants.add(variantId);
                }
            }
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("productMap", productMap);
        request.setAttribute("variantMap", variantMap);
        request.setAttribute("totalAmount", totalAmount);

        request.getRequestDispatcher("/WEB-INF/views/cart.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String action = request.getParameter("action");

        if ("add".equals(action)) {

            int variantId = Integer.parseInt(request.getParameter("variantId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            cartDAO.addToCart(user.getUserId(), variantId, quantity);

        } else if ("update".equals(action)) {

            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            boolean updated = cartDAO.updateCartItemQuantity(cartItemId, quantity);

            System.out.println("Cart update status: " + updated);
            System.out.println("Cart item id: " + cartItemId);
            System.out.println("Updated quantity: " + quantity);
            
        } else if ("remove".equals(action)) {

            int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));

            cartDAO.removeCartItem(cartItemId);
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }
}