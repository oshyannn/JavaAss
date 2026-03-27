/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.CartDAO;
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
@WebServlet(name = "CartItemQty", urlPatterns = {"/CartItemQty"})
public class CartItemQty extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int qty = Integer.parseInt(req.getParameter("Qty"));
        String id = req.getParameter("cartItemId");
        String action = req.getParameter("action");
        if (action.equals("plus")) {
            qty += 1;
        } else {
            if (qty > 1) {
                qty -= 1;
            }
        }
        CartDAO cartDAO = new CartDAO(em, utx);
        cartDAO.updateCartItemQty(id, qty);
        resp.sendRedirect("Cart");
    }
}
