package com.fashionstore.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.ProductVariantDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.dao.impl.ProductVariantDAOImpl;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/product-details")
public class ProductDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ProductDAO productDAO = new ProductDAOImpl();
    private final ProductVariantDAO variantDAO = new ProductVariantDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int productId = Integer.parseInt(request.getParameter("productId"));

        Product product = productDAO.getProductById(productId);
        List<ProductVariant> variants = variantDAO.getVariantsByProductId(productId);

        List<Product> allRelated = productDAO.getProductsByCategory(product.getCategoryId());
        List<Product> relatedProducts = new ArrayList<>();

        Map<Integer, Double> relatedPrices = new HashMap<>();

        for (Product related : allRelated) {
            if (related.getProductId() != productId) {
                relatedProducts.add(related);

                List<ProductVariant> relatedVariants =
                        variantDAO.getVariantsByProductId(related.getProductId());

                if (relatedVariants != null && !relatedVariants.isEmpty()) {
                    relatedPrices.put(related.getProductId(), relatedVariants.get(0).getPrice());
                }

                if (relatedProducts.size() == 4) {
                    break;
                }
            }
        }

        request.setAttribute("product", product);
        request.setAttribute("variants", variants);
        request.setAttribute("relatedProducts", relatedProducts);
        request.setAttribute("relatedPrices", relatedPrices);

        request.getRequestDispatcher("/WEB-INF/views/product-details.jsp")
               .forward(request, response);
    }
}