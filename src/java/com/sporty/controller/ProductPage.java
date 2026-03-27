/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import com.sporty.dao.*;
import com.sporty.model.*;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "NewServlet", urlPatterns = {"/Product"})
public class ProductPage extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("Message") != null) {
            String msg = (String) session.getAttribute("Message");
            request.setAttribute("Message", msg);
            session.removeAttribute("Message"); // optional, if you want it shown only once
        }
        int page = 1;
        String searchTxt = request.getParameter("search");
        String[] filter = request.getParameterValues("filter");
        List<Product> productList = new ArrayList<>();
        ProductDAO productDAO = new ProductDAO();
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        productList = productDAO.getProductsByPage(page, filter, searchTxt);
        List<String> catList = productDAO.getProductCategory();
        int totalProduct = productDAO.getTotalProductCount(filter, searchTxt);
        int totalPage = (int) Math.ceil((double) totalProduct / 30);
        request.setAttribute("ProductList", productList);
        request.setAttribute("catList", catList);
        request.setAttribute("totalPage", totalPage);
        request.getRequestDispatcher("Product.jsp").forward(request, response);
        response.sendRedirect("Product.jsp");
    }
}
