package com.sporty.controller;

import com.sporty.dao.*;
import com.sporty.model.OrderDetail;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/OrderReceivedServlet")
public class OrderReceivedServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String deliveryId = request.getParameter("deliveryId");
        String newStatus = request.getParameter("newStatus");

        boolean success = false;
        OrderDAO dao = new OrderDAO();
        if (deliveryId != null && newStatus != null) {
            success = dao.updateDeliveryStatus(deliveryId, newStatus);
        }
        if (success) {
            response.sendRedirect("TransactionHistory");
        }else{
            System.out.println(deliveryId);
        }
    }
}
