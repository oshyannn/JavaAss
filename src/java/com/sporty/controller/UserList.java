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
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "UserList", urlPatterns = {"/Admin/UserList"})
public class UserList extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<User> userList = new ArrayList<>();
        String searchContent = request.getParameter("search");
        UserDAO userDAO = new UserDAO();
        if (searchContent != null && !searchContent.trim().isEmpty()) {
            userList = userDAO.searchUserByEmail(searchContent);
        } else {
            userList = userDAO.getAllUser(); // If no search, get all user
        }
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("UserList.jsp").forward(request, response);
        response.sendRedirect("UserList.jsp");
    }
}
