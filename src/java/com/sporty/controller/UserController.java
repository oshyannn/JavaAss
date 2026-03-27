/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.UserDAO;
import com.sporty.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "UserController", urlPatterns = {"/UserController"})
public class UserController extends HttpServlet {

     @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Retrieve the user ID from the request parameters
        String id = req.getParameter("id");
        
        // Check if the ID is null or empty
        if (id == null || id.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "User  ID is required.");
            return;
        }
        
        // Create an instance of UserDAO to interact with the database
        UserDAO userDAO = new UserDAO();
        
        // Fetch the user details using the provided ID
        User user = userDAO.getUserById(id);
        
        // Check if the user was found
        if (user == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "User  not found.");
            return;
        }
        
        // Set the user object as a request attribute
        req.setAttribute("user", user);
        
        // Forward the request to the User.jsp page
        req.getRequestDispatcher("User.jsp").forward(req, resp);
    }
}
