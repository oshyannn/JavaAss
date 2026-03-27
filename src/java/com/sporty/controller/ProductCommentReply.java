/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CommentDAO;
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
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "ProductCommentReply", urlPatterns = {"/ProductCommentReply"})
public class ProductCommentReply extends HttpServlet {
    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx; 

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String replyMsg = req.getParameter("staffReply");
        String commentId = req.getParameter("commentId");
        String returnUrl = req.getParameter("returnUrl");
        
        CommentDAO commentDAO = new CommentDAO(em,utx);
        boolean success = commentDAO.addCommentReply(commentId,replyMsg);
        if(success){
            resp.sendRedirect(returnUrl);
        }
    }
    
}
