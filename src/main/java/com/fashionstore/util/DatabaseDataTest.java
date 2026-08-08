package com.fashionstore.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DatabaseDataTest {

    public static void main(String[] args) {

        try {
            Connection connection = DBConnection.getConnection();

            PreparedStatement ps1 = connection.prepareStatement("SELECT COUNT(*) FROM categories");
            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                System.out.println("Categories Count = " + rs1.getInt(1));
            }

            PreparedStatement ps2 = connection.prepareStatement("SELECT COUNT(*) FROM products");
            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
                System.out.println("Products Count = " + rs2.getInt(1));
            }

            PreparedStatement ps3 = connection.prepareStatement("SELECT * FROM products");
            ResultSet rs3 = ps3.executeQuery();

            while (rs3.next()) {
                System.out.println(rs3.getInt("product_id") + " - " + rs3.getString("product_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}