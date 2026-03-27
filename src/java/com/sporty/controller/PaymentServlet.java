/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.*;
import com.sporty.model.*;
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
import java.time.LocalDate;
import java.util.Calendar;
import java.util.Date;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "PaymentServlet", urlPatterns = {"/PaymentServlet"})
public class PaymentServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String[] productID = request.getParameterValues("productId");
        String[] cartItemId = request.getParameterValues("cartId");
        String[] strQuantity = request.getParameterValues("quantity");
        int[] quantity = new int[strQuantity.length];
        for (int i = 0; i < strQuantity.length; i++) {
            quantity[i] = Integer.parseInt(strQuantity[i]);
        }
        String[] strProductPrice = request.getParameterValues("productPrice");
        double[] productPrice = new double[strProductPrice.length];
        for (int i = 0; i < strQuantity.length; i++) {
            productPrice[i] = Double.parseDouble(strProductPrice[i]);
        }
        String strTotalAmount = request.getParameter("totalAmount");
        double totalAmount = Double.parseDouble(strTotalAmount);
        String paymentMethod = request.getParameter("paymentMethod");
        String paymentStatus = "Success";
        String strShippingFee = request.getParameter("shippingFee");
        double shippingFee = Double.parseDouble(strShippingFee);
        String recipientName = request.getParameter("recipientName");
        String strDiscount = request.getParameter("discount");
        double discount = Double.parseDouble(strDiscount);
        PaymentPageDAO dao = new PaymentPageDAO(em, utx);
        Payment payment = new Payment(null, paymentStatus, totalAmount, paymentMethod);
        String paymentId = dao.addPayment(payment);

        Orders orders = new Orders(null, user.getUserId(), null, paymentId, shippingFee, discount, totalAmount);
        String orderId = dao.addOrders(orders);

        //date generate
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_MONTH, 3);
        Date estimatedArrival = calendar.getTime();
        Delivery delivery = new Delivery(null, null, "Shipping", recipientName, user.getAddress().getAddressId(), estimatedArrival);
        String deliveryId = dao.addDelivery(delivery);
        List<String> orderIdList = new ArrayList();
        for (int i = 0; i < productID.length; i++) {
            OrderDetail orderDetail = new OrderDetail(null, orderId, productID[i], quantity[i], productPrice[i], deliveryId,null);
            String OrderId = dao.addOrderDetail(orderDetail);
            orderIdList.add(OrderId);
        }
        if (orderIdList.size() == productID.length) {
            for (int i = 0; i < productID.length; i++) {
                SalesDAO salesDAO = new SalesDAO(em, utx);
                salesDAO.addSales(productID[i], quantity[i], productPrice[i]);
            }
            if (cartItemId != null) {
                for (int i = 0; i < cartItemId.length; i++) {
                    CartDAO cartDAO = new CartDAO(em, utx);
                    cartDAO.RemoveCartItem(cartItemId[i]);
                }
            }
            response.sendRedirect("thankyou.jsp");
        }

    }
}
