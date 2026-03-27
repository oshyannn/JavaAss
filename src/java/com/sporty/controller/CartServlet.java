/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.*;
import com.sporty.model.*;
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
@WebServlet(name = "CartServlet", urlPatterns = {"/Cart"})
public class CartServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = null;
        List<Product> productList = new ArrayList();
        List<Integer> itemQty = new ArrayList<>();
        List<String> CartItemId = new ArrayList<>();
        ProductDAO productDAO = new ProductDAO();
        CartDAO cartDAO = new CartDAO(em, utx);
        user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect("Login.jsp");
        } else {
            List<Cartitem> cartItems = cartDAO.findAllCartItem(user.getUserId());
            if (cartItems != null) {
                for (Cartitem c : cartItems) {
                    Product product = productDAO.getProductById(c.getProductid());
                    if (product != null) {
                        productList.add(product);
                        itemQty.add(c.getQuantity());
                        CartItemId.add(c.getCartitemid());
                    }
                }
            }
        req.setAttribute("ProductList", productList);
        req.setAttribute("itemQty", itemQty);
        req.setAttribute("CartItemId", CartItemId);
        req.getRequestDispatcher("Cart.jsp").forward(req, resp);
        }
        
    }
}
