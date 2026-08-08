package com.fashionstore.dao;

import java.util.List;

import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

public interface ProductDAO {

    List<Product> getAllProducts();

    Product getProductById(int productId);

    List<Product> getProductsByCategory(int categoryId);

    List<Product> searchProducts(String keyword);

    List<Product> filterProducts(Integer categoryId, String keyword);

    List<ProductVariant> getVariantsByProductId(int productId);

    ProductVariant getVariantById(int variantId);

    boolean updateStock(int variantId, int quantity);
}