/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.UserDAO;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "UserBan", urlPatterns = {"/Admin/UserBan"})
public class UserBan extends HttpServlet {
@PersistenceContext
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("UserId");
        String status = req.getParameter("Status");
        String returnUrl = req.getParameter("returnUrl");
        UserDAO userDAO = new UserDAO();
        boolean success = userDAO.banUser(id,status);

        resp.sendRedirect(returnUrl);

    }
}
