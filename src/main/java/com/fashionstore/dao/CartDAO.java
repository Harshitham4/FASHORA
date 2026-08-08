package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;

public interface CartDAO {

    Cart getCartByUserId(int userId);

    int createCart(int userId);

    boolean addToCart(int userId, int variantId, int quantity);

    List<CartItem> getCartItems(int userId);

    boolean updateCartItemQuantity(int cartItemId, int quantity);

    boolean removeCartItem(int cartItemId);

    boolean clearCart(int userId);
}