package com.sporty.controller;

import com.sporty.dao.*;
import com.sporty.model.OrderDetail;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.lang.String;
import java.io.IOException;
import java.util.List;

@WebServlet("/Admin/searchtracknumber")
public class searchtracknumber extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String TrackingNumber = request.getParameter("trackingNumber");

        try {
            staffdeliverystatusDAO Staffdeliverystatus = new staffdeliverystatusDAO();

            List<Object[]> allOrders = Staffdeliverystatus.getTracknumber(TrackingNumber);

            request.setAttribute("OrderId", allOrders);
            if (TrackingNumber != null) {
                request.getRequestDispatcher("staffdeliverystatus.jsp").forward(request, response);
                return;
            } else {
                response.sendRedirect("staffdeliverystatus");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
