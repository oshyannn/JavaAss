package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/Admin/DeleteProduct")
public class DeleteProduct extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String productId = request.getParameter("id"); // Get product ID from the request
        ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(productId); // Fetch product details

        if (product != null) {
            // Set product details as request attributes
            request.setAttribute("product", product);
            // Forward to EditProduct.jsp
            request.getRequestDispatcher("/Admin/DeleteProduct.jsp").forward(request, response);
        } else {
            // Handle the case where the product is not found
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    String productId = request.getParameter("id"); // No parsing to int
    if (productId != null && !productId.isEmpty()) {
        ProductDAO productDAO = new ProductDAO();

        boolean success = productDAO.deleteProductById(productId); // Use String version

        if (success) {
            // Redirect to product list or success page
            response.sendRedirect("../Admin/ProductList");
        } else {
            // Handle deletion failure
            request.setAttribute("errorMessage", "Failed to delete product.");
            request.getRequestDispatcher("/Admin/DeleteProduct.jsp").forward(request, response);
        }
    } else {
        response.sendRedirect("../Admin/ProductList");
    }
}

}
