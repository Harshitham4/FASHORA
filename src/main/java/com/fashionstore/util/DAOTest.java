package com.fashionstore.util;

import java.util.List;

import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.dao.impl.CategoryDAOImpl;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.dao.impl.ProductVariantDAOImpl;
import com.fashionstore.dao.impl.UserDAOImpl;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Category;
import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.model.User;

public class DAOTest {

    public static void main(String[] args) {

        // CATEGORY DAO TEST
        System.out.println("========== CATEGORY DAO TEST ==========");

        CategoryDAOImpl categoryDAO = new CategoryDAOImpl();

        List<Category> categories = categoryDAO.getAllCategories();

        for (Category category : categories) {

            System.out.println(
                    category.getCategoryId() + " | " +
                    category.getCategoryName()
            );
        }

        // PRODUCT DAO TEST
        System.out.println("\n========== PRODUCT DAO TEST ==========");

        ProductDAOImpl productDAO = new ProductDAOImpl();

        List<Product> products = productDAO.getAllProducts();

        for (Product product : products) {

            System.out.println(
                    product.getProductId() + " | " +
                    product.getProductName()
            );
        }

        // PRODUCT FILTER TEST
        System.out.println("\n========== PRODUCT FILTER TEST ==========");

        List<Product> filteredProducts =
                productDAO.getProductsByCategory(1);

        for (Product product : filteredProducts) {

            System.out.println(
                    product.getProductName()
            );
        }

        // PRODUCT SEARCH TEST
        System.out.println("\n========== PRODUCT SEARCH TEST ==========");

        List<Product> searchedProducts =
                productDAO.searchProducts("Watch");

        for (Product product : searchedProducts) {

            System.out.println(
                    product.getProductName()
            );
        }

        // PRODUCT VARIANT DAO TEST
        System.out.println("\n========== PRODUCT VARIANT DAO TEST ==========");

        ProductVariantDAOImpl variantDAO =
                new ProductVariantDAOImpl();

        List<ProductVariant> variants =
                variantDAO.getVariantsByProductId(1);

        for (ProductVariant variant : variants) {

            System.out.println(
                    variant.getVariantId() + " | " +
                    variant.getSize() + " | " +
                    variant.getPrice()
            );
        }

        // USER DAO TEST
        System.out.println("\n========== USER DAO TEST ==========");

        UserDAOImpl userDAO = new UserDAOImpl();

        User user = userDAO.getUserById(1);

        if (user != null) {

            System.out.println(
                    user.getName() + " | " +
                    user.getEmail()
            );
        }

        // CART DAO TEST
        System.out.println("\n========== CART DAO TEST ==========");

        CartDAOImpl cartDAO = new CartDAOImpl();

        List<CartItem> cartItems =
                cartDAO.getCartItems(1);

        for (CartItem item : cartItems) {

            System.out.println(
                    item.getCartItemId() + " | " +
                    item.getVariantId() + " | " +
                    item.getQuantity()
            );
        }

        // ORDER DAO TEST
        System.out.println("\n========== ORDER DAO TEST ==========");

        OrderDAOImpl orderDAO = new OrderDAOImpl();

        List<Order> orders =
                orderDAO.getOrdersByUserId(1);

        for (Order order : orders) {

            System.out.println(
                    order.getOrderId() + " | " +
                    order.getTotalAmount() + " | " +
                    order.getOrderStatus()
            );
        }

        // ORDER ITEMS TEST
        System.out.println("\n========== ORDER ITEMS TEST ==========");

        List<OrderItem> orderItems =
                orderDAO.getOrderItemsByOrderId(1);

        for (OrderItem item : orderItems) {

            System.out.println(
                    item.getOrderItemId() + " | " +
                    item.getVariantId() + " | " +
                    item.getQuantity()
            );
        }

        System.out.println("\n========== ALL DAO TESTS COMPLETED ==========");
    }
}