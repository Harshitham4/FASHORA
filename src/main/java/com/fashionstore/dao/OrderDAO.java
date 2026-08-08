package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;

public interface OrderDAO {

    int placeOrder(int userId, double totalAmount, String deliveryAddress);

    boolean addOrderItem(OrderItem orderItem);

    List<Order> getOrdersByUserId(int userId);

    Order getOrderById(int orderId);

    List<OrderItem> getOrderItemsByOrderId(int orderId);
}