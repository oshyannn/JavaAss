package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.model.Product;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.InputStream;

@WebServlet(name = "EditProduct", urlPatterns = {"/Admin/EditProduct"})
@MultipartConfig(maxFileSize = 16 * 1024 * 1024) // 16MB
public class EditProduct extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("id"); // Get product ID from the request
       ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(productId); // Fetch product details

        if (product != null) {
            // Set product details as request attributes
            request.setAttribute("product", product);
            // Forward to EditProduct.jsp
            request.getRequestDispatcher("/Admin/EditProduct.jsp").forward(request, response);
        } else {
            // Handle the case where the product is not found
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("productID"); // Get product ID
        String productName = request.getParameter("productName");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        double weight = 0.0;
        double height = 0.0;
        double unitPrice = 0.0;
        int stockQuantity = 0;

        try {
            weight = Double.parseDouble(request.getParameter("weight"));
            height = Double.parseDouble(request.getParameter("height"));
            unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
            stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        } catch (NumberFormatException e) {
            // Handle error (e.g., log it and redirect with an error message)
            response.sendRedirect("EditProduct.jsp?error=Invalid input");
            return;
        }

        // Get the product image as a file input
        Part imagePart = request.getPart("productImage");
        InputStream productImage = null;
        if (imagePart != null && imagePart.getSize() > 0) {
            productImage = imagePart.getInputStream(); // Get the file's input stream
        }

        // Create a new Product object
        Product product = new Product(productId, productName, description, category, weight, height, unitPrice, stockQuantity, productImage, null);

        // Call DAO to update the product
        ProductDAO productDAO = new ProductDAO();
        productDAO.EditProduct(product);

        // Redirect to product list page
        response.sendRedirect("../Admin/ProductList");
        
        
    }
}