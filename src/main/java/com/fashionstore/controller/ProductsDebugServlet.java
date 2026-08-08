package com.fashionstore.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/products-debug")
public class ProductsDebugServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        try {
            Connection connection = DBConnection.getConnection();

            out.println("<h2>Database Debug</h2>");
            out.println("<p>DB Catalog: " + connection.getCatalog() + "</p>");
            out.println("<p>DB URL: " + connection.getMetaData().getURL() + "</p>");

            PreparedStatement ps1 = connection.prepareStatement("SELECT COUNT(*) FROM categories");
            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                out.println("<p>Categories Count: " + rs1.getInt(1) + "</p>");
            }

            PreparedStatement ps2 = connection.prepareStatement("SELECT COUNT(*) FROM products");
            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
                out.println("<p>Products Count: " + rs2.getInt(1) + "</p>");
            }

            PreparedStatement ps3 = connection.prepareStatement("SELECT product_id, product_name FROM products LIMIT 10");
            ResultSet rs3 = ps3.executeQuery();

            out.println("<h3>Products</h3>");

            while (rs3.next()) {
                out.println("<p>" + rs3.getInt("product_id") + " - " + rs3.getString("product_name") + "</p>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error:</h3>");
            out.println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}