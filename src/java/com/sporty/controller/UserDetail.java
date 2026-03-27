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
@WebServlet(name = "UserDetail", urlPatterns = {"/Admin/UserDetail", "/Admin/Profile"})
public class UserDetail extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        String mode = req.getParameter("mode");
        UserDAO userDAO = new UserDAO();
        User user = userDAO.getUserById(id);
        req.setAttribute("user", user);
        if (mode!=null) {
            req.getRequestDispatcher("Profile.jsp").forward(req, resp);
        } else {
            req.getRequestDispatcher("UserDetail.jsp").forward(req, resp);
        }
    }

}
