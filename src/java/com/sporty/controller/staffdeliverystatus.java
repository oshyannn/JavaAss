package com.sporty.controller;

import com.sporty.dao.*;
import com.sporty.model.OrderDetail;
import com.sporty.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/Admin/staffdeliverystatus")
public class staffdeliverystatus extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            staffdeliverystatusDAO Staffdeliverystatus = new staffdeliverystatusDAO();
            // Get ALL orders regardless of user
            List<Object[]> allOrders = Staffdeliverystatus.getOrderDetails();

            request.setAttribute("OrderId", allOrders);
            request.getRequestDispatcher("staffdeliverystatus.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    
}