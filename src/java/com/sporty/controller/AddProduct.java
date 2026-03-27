/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.model.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.InputStream;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "AddProduct", urlPatterns = {"/Admin/AddProduct"})
@MultipartConfig(maxFileSize = 16 * 1024 * 1024) // 16MB limit

public class AddProduct extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productName = request.getParameter("productName");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        double weight = Double.parseDouble(request.getParameter("weight"));
        double height = Double.parseDouble(request.getParameter("height"));
        double unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
        int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
        
        // Get the product image as a file input
        Part imagePart = request.getPart("productImage"); // Retrieves the uploaded file
        InputStream productImage = null;
        if (imagePart != null) {
            productImage = imagePart.getInputStream(); // Get the file's input stream
        }
        // Create a new Staff object
        Product Product = new Product(null,productName,description,category,weight,height,unitPrice,stockQuantity,productImage,null);

        // Call DAO to insert staff
        ProductDAO productDAO = new ProductDAO();
        productDAO.AddProduct(Product);

        // Redirect to staff list page
        request.setAttribute("successMessage", "Product added successfully!");
        request.getRequestDispatcher("AddProduct.jsp").forward(request, response);
    }
}
