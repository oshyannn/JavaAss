/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import com.sporty.dao.*;
import com.sporty.model.*;
import jakarta.servlet.http.HttpSession;

@WebServlet("/account")
public class PurchaseHistoryController extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();
    // 1. Fix method name capitalization

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String userId = user.getUserId();

        try {
            List<OrderDetail> orderDetails = orderDAO.getOrderDetailsByUser(userId);
            request.setAttribute("orderDetails", orderDetails);
            
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("account.jsp").forward(request, response);
        
    }
}

