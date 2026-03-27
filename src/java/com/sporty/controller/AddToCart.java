/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CartDAO;
import com.sporty.model.Cart;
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
@WebServlet(name = "AddToCart", urlPatterns = {"/AddToCart"})
public class AddToCart extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
        String url = req.getParameter("url");
        int qty = Integer.parseInt(req.getParameter("qty"));
        HttpSession session = req.getSession();
        User user = null;
        String msg = null;
        user = (User) session.getAttribute("user");
        if (user != null) {
            String productId = req.getParameter("productId");
            CartDAO cartDAO = new CartDAO(em, utx);
            Cart cart = cartDAO.findUserCart(user.getUserId());
            boolean success = cartDAO.addCartItem(cart.getCartid(), productId,qty);
            if (success) {
                msg = "Add to cart successfully!";
            } else {
                msg = "Add to cart failed!";
            }
        } else {
            msg = "Please Login first.";
        }
        
            session.setAttribute("Message", msg);
            resp.sendRedirect(url);
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
    }

}
