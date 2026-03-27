package com.sporty.controller;

import com.sporty.dao.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.sporty.model.*;
import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "TransactionHistory", urlPatterns = {"/TransactionHistory"})
public class TransactionHistory extends HttpServlet {

@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    HttpSession session = request.getSession();
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }

    String id = user.getUserId();

    TrackOrder dao = new TrackOrder();
    
    // 不再使用 type 参数，两个数据都查
    List<Object[]> totalOrders = dao.getOrderDetailsByUser(id);
    List<Object[]> completedOrders = dao.getCompletedOrders(id);

    request.setAttribute("TotalOrder", totalOrders);
    request.setAttribute("CompleteOrder", completedOrders);

    //request.getRequestDispatcher("TransactionHistory.jsp").forward(request, response);
        request.getRequestDispatcher("TransactionHistory.jsp").forward(request, response);
}
}