package com.fashionstore.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://127.0.0.1:3306/fashion_store?useSSL=false&serverTimezone=UTC";

    private static final String USERNAME = "YOUR_MYSQL_USERNAME";

    private static final String PASSWORD = "YOUR_MYSQL_PASSWORD";

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);

            System.out.println("DB Connected Successfully");
            System.out.println("DB Catalog: " + connection.getCatalog());

            return connection;

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("Database connection failed: " + e.getMessage(), e);
        }
    }
}