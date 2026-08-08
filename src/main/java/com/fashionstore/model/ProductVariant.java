package com.fashionstore.model;

import java.sql.Timestamp;

public class ProductVariant {

    private int variantId;

    private int productId;

    private String size;

    private double price;

    private int stock;

    private Timestamp createdAt;

    // Default Constructor
    public ProductVariant() {

    }

    // Parameterized Constructor
    public ProductVariant(int variantId, int productId, String size,
                          double price, int stock,
                          Timestamp createdAt) {

        this.variantId = variantId;
        this.productId = productId;
        this.size = size;
        this.price = price;
        this.stock = stock;
        this.createdAt = createdAt;
    }

    // Getters and Setters

    public int getVariantId() {

        return variantId;
    }

    public void setVariantId(int variantId) {

        this.variantId = variantId;
    }

    public int getProductId() {

        return productId;
    }

    public void setProductId(int productId) {

        this.productId = productId;
    }

    public String getSize() {

        return size;
    }

    public void setSize(String size) {

        this.size = size;
    }

    public double getPrice() {

        return price;
    }

    public void setPrice(double price) {

        this.price = price;
    }

    public int getStock() {

        return stock;
    }

    public void setStock(int stock) {

        this.stock = stock;
    }

    public Timestamp getCreatedAt() {

        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {

        this.createdAt = createdAt;
    }
}