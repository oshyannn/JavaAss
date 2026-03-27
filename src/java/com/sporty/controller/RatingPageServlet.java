/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CommentDAO;
import com.sporty.dao.TrackOrder;
import com.sporty.model.Comment;
import com.sporty.model.OrderDetail;
import com.sporty.model.User;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "RatingPageServlet", urlPatterns = {"/Rating"})
public class RatingPageServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String OrderID = request.getParameter("id");
        CommentDAO commentDAO = new CommentDAO(em, utx);
        TrackOrder trackOrder = new TrackOrder();
        List<Object[]> object = trackOrder.getOrderDetailsByOrderID(OrderID);
        request.setAttribute("object", object);
        List<String> listodid = new ArrayList();
        for (Object[] o : object) {
            OrderDetail detail = (OrderDetail) o[1];
            String orderDetailId = detail.getOrderDetailId();
            listodid.add(orderDetailId);
        }
        List<Object[]> items = new ArrayList();
        for (String odid : listodid) {
            String commentIdandOrderId = trackOrder.getCommentIdByOrderDetailId(odid);
            String commentId = null;
            String orderDetailId = null;
            if (commentIdandOrderId != null && commentIdandOrderId.contains("_")) {
                String[] parts = commentIdandOrderId.split("_", 2); // split into 2 parts
                commentId = parts[0];
                orderDetailId = parts[1];
            }
            if (commentIdandOrderId != null) {
                Comment comment = commentDAO.getCommentByCommentId(commentId);
                Object[] row = new Object[]{comment, orderDetailId};
                items.add(row);
            }
        }
        if(items !=null){
            request.setAttribute("items", items);
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher("Rating.jsp");
        dispatcher.forward(request, response);
    }
}
