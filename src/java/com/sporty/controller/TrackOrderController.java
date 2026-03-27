package com.sporty.controller;

import com.sporty.dao.TrackOrder;
import com.sporty.model.OrderDetail;
import com.sporty.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/trackOrder")
public class TrackOrderController extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String OrderID = request.getParameter("id");

        TrackOrder trackOrder = new TrackOrder();
        List<Object[]> object = trackOrder.getOrderDetailsByOrderID(OrderID);
        request.setAttribute("object", object);

        RequestDispatcher dispatcher = request.getRequestDispatcher("trackOrder.jsp");
        dispatcher.forward(request, response);
    }
}
