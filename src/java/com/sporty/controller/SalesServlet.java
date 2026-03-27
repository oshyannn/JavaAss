/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.ProductDAO;
import com.sporty.dao.SalesDAO;
import com.sporty.model.Product;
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
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "SalesServlet", urlPatterns = {"/Admin/SalesReport"})
public class SalesServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            if(!user.getRole().equals("Admin")){
                response.sendRedirect("ProductList");
                return;
            }
        }
        String startDateStr = request.getParameter("dateFrom");
        String endDateStr = request.getParameter("dateTo");
        String category = request.getParameter("category");

        Date startDate = null;
        Date endDate = null;

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = sdf.parse(startDateStr);
            }
            if (endDateStr != null && !endDateStr.isEmpty()) {
                Date date = sdf.parse(endDateStr);
                Calendar calendar = Calendar.getInstance();
                calendar.setTime(date);
                calendar.set(Calendar.HOUR_OF_DAY, 23);
                calendar.set(Calendar.MINUTE, 59);
                calendar.set(Calendar.SECOND, 59);
                calendar.set(Calendar.MILLISECOND, 999); // Optional, set to the end of the millisecond

                endDate = calendar.getTime();
            }
        } catch (Exception e) {
            e.printStackTrace(); // log error if needed
        }

        SalesDAO dao = new SalesDAO(em, utx);
        //dao.addSales("P021", 3, 49.99);
        double totalRevenue = dao.getTotalRevenueByCategory(category, startDate, endDate);
        long totalOrder = dao.getTotalOrderByDateRange(category, startDate, endDate);
        List<Object[]> dailyRevenues = dao.getDailyRevenueByDateRange(category, startDate, endDate);
        List<Object[]> topProduct = dao.getTopSalesProduct(category, startDate, endDate);
        ProductDAO productDAO = new ProductDAO();
        List<String> catList = productDAO.getProductCategory();
        request.setAttribute("catList", catList);
        request.setAttribute("topProduct", topProduct);
        request.setAttribute("DailyRevenue", dailyRevenues);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalOrder", totalOrder);
        request.getRequestDispatcher("SalesReport.jsp").forward(request, response);
    }

}
