/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CommentDAO;
import com.sporty.model.Comment;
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
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "ProductComment", urlPatterns = {"/ProductComment"})
public class ProductComment extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }
        String id = request.getParameter("id");
        List<Comment> commentList;
        CommentDAO commentDAO = new CommentDAO(em, utx);
        if (request.getParameter("rating") != null) {
            int filter = Integer.parseInt(request.getParameter("rating"));
            commentList = commentDAO.getProductCommentWithFilter(id, filter);
        } else {
            commentList = commentDAO.getProductComment(id);
        }

        int totalAll = commentDAO.getTotalProductComment(id);
        int total5 = commentDAO.getTotalProductCommentWithFilter(id, 5);
        int total4 = commentDAO.getTotalProductCommentWithFilter(id, 4);
        int total3 = commentDAO.getTotalProductCommentWithFilter(id, 3);
        int total2 = commentDAO.getTotalProductCommentWithFilter(id, 2);
        int total1 = commentDAO.getTotalProductCommentWithFilter(id, 1);
        List<Integer> totalRating = new ArrayList<>();
        totalRating.add(totalAll);
        totalRating.add(total5);
        totalRating.add(total4);
        totalRating.add(total3);
        totalRating.add(total2);
        totalRating.add(total1);

        commentDAO.getTotalProductComment(id);
        request.setAttribute("commentList", commentList);
        request.setAttribute("totalRating", totalRating);
        request.getRequestDispatcher("ProductComment.jsp").forward(request, response);
        response.sendRedirect("ProductComment.jsp");
    }

}
