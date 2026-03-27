/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.dao.SalesDAO;
import com.sporty.model.Product;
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
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "HomeServlet", urlPatterns = {"/Home"})
public class HomeServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        LocalDate today = LocalDate.now();
        LocalDate startOfWeek = today.with(DayOfWeek.MONDAY);
        LocalDate endOfWeek = today.with(DayOfWeek.SUNDAY);
        Date startDate = Date.from(startOfWeek.atStartOfDay(ZoneId.systemDefault()).toInstant());
        Date endDate = Date.from(endOfWeek.atStartOfDay(ZoneId.systemDefault()).toInstant());
        ProductDAO productDAO = new ProductDAO();
        List<Product> productList = productDAO.getProductsByPage(1, null, null);
        SalesDAO dao = new SalesDAO(em, utx);

        List<Object[]> topProduct = dao.getTopSalesProduct(null, startDate, endDate);
        List<Product> topProductList = new ArrayList();
        if (topProduct != null) {
            int i = 0;
            for (Object[] product : topProduct) {
                String id = (String) product[0];
                Product p = productDAO.getProductById(id);
                topProductList.add(p);
                i++;
                if(i==5){
                    break;
                }
            }
        }
        List<String> catList = productDAO.getProductCategory();
        request.setAttribute("catList", catList);
        request.setAttribute("topProductList", topProductList);
        request.setAttribute("ProductList", productList);
        request.getRequestDispatcher("Home.jsp").forward(request, response);
    }
}
