/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.model.*;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "Checkout", urlPatterns = {"/CheckOut"})
public class Checkout extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User sessionUser = (User) session.getAttribute("user");
        if (sessionUser != null) {
            if (sessionUser.getAddress() != null) {
                if (sessionUser.getAddress().getStreet() == null && sessionUser.getAddress().getPhoneNumber() == null) {
                    request.setAttribute("emailError", "please update your address and number first.");
                    request.getRequestDispatcher("UserProfile.jsp").forward(request, response);
                    return;
                }
            } else {
                request.setAttribute("emailError", "please update your address and number first.");
                request.getRequestDispatcher("UserProfile.jsp").forward(request, response);
                return;
            }
        } else {
            response.sendRedirect("Login.jsp");
            return;
        }

        String[] selectedItems = request.getParameterValues("Items");
        int[] itemsQty = new int[selectedItems.length];
        String[] productId = new String[selectedItems.length];
        String[] cartId = new String[selectedItems.length];
        if (selectedItems != null) {
            int i = 0;
            for (String item : selectedItems) {
                String[] parts = item.split("_"); // parts[0] = ProductID, parts[1] = Quantity
                productId[i] = parts[0];
                itemsQty[i] = Integer.parseInt(parts[1]);
                if (!parts[2].equals("null")) {
                    cartId[i] = parts[2];
                }
                i++;
            }
        }
        ProductDAO productDAO = new ProductDAO();
        List<Product> productList = new ArrayList();
        for (int i = 0; i < selectedItems.length; i++) {
            Product p = productDAO.getProductById(productId[i]);
            productList.add(p);
        }
        Address address = sessionUser.getAddress();
        request.setAttribute("address", address);
        request.setAttribute("ProductList", productList);
        request.setAttribute("itemQty", itemsQty);
        request.setAttribute("cartId", cartId);
        request.getRequestDispatcher("CheckOut.jsp").forward(request, response);
    }
}
