package com.sporty.controller;

import com.sporty.dao.staffdeliverystatusDAO;
import com.sporty.model.OrderDetail;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/Admin/updatestaffdeliverystatus")
public class updatestaffdeliverystatus extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderId = request.getParameter("orderId");
        String newStatus = request.getParameter("newStatus");

        staffdeliverystatusDAO dao = new staffdeliverystatusDAO();
        if (orderId != null && newStatus != null) {
            dao.updateDeliveryStatus(orderId, newStatus);
        }
        response.sendRedirect("staffdeliverystatus");
    }
}