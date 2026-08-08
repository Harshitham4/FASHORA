package com.fashionstore.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.util.DBConnection;

public class ProductVariantDAOImpl implements ProductVariantDAO {

    @Override
    public List<ProductVariant> getVariantsByProductId(int productId) {

        List<ProductVariant> variants = new ArrayList<>();

        String sql = "SELECT * FROM product_variants WHERE product_id = ?";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, productId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                ProductVariant variant = new ProductVariant();

                variant.setVariantId(rs.getInt("variant_id"));
                variant.setProductId(rs.getInt("product_id"));
                variant.setSize(rs.getString("size"));
                variant.setPrice(rs.getDouble("price"));
                variant.setStock(rs.getInt("stock"));
                variant.setCreatedAt(rs.getTimestamp("created_at"));

                variants.add(variant);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return variants;
    }

    @Override
    public ProductVariant getVariantById(int variantId) {

        ProductVariant variant = null;

        String sql = "SELECT * FROM product_variants WHERE variant_id = ?";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, variantId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                variant = new ProductVariant();

                variant.setVariantId(rs.getInt("variant_id"));
                variant.setProductId(rs.getInt("product_id"));
                variant.setSize(rs.getString("size"));
                variant.setPrice(rs.getDouble("price"));
                variant.setStock(rs.getInt("stock"));
                variant.setCreatedAt(rs.getTimestamp("created_at"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return variant;
    }

    @Override
    public boolean updateStock(int variantId, int quantity) {

        boolean status = false;

        String sql = "UPDATE product_variants SET stock = stock - ? WHERE variant_id = ?";

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps = connection.prepareStatement(sql);

            ps.setInt(1, quantity);
            ps.setInt(2, variantId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}