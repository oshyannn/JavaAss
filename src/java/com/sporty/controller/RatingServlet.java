
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CommentDAO;
import com.sporty.dao.TrackOrder;
import com.sporty.model.User;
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
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "RatingServlet", urlPatterns = {"/RatingServlet"})
public class RatingServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String productId = request.getParameter("productId");
        String orderDetailId = request.getParameter("orderDetailId");
        String commentText = request.getParameter("commentText");
        int rating = Integer.parseInt(request.getParameter("rating"));
        String returnUrl = request.getParameter("returnUrl");

        CommentDAO commentDAO = new CommentDAO(em, utx);
        String commentId = commentDAO.addComment(user.getUserId(),productId,rating,commentText);
        if (commentId !=null) {
            TrackOrder dao = new TrackOrder();
            boolean success = dao.UpdateOrderDetailCommentId(commentId,orderDetailId);
            if(success){
                response.sendRedirect(returnUrl);
            }
        }
    }
}
