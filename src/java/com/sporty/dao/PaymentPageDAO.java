/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.*;
import com.sporty.dao.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import jakarta.transaction.UserTransaction;
import java.time.LocalDateTime;
import java.util.Random;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class PaymentPageDAO {

    private EntityManager em;
    private UserTransaction utx;

    public PaymentPageDAO(EntityManager em, UserTransaction utx) {
        this.em = em;
        this.utx = utx;
    }

    public String addPayment(Payment payment) {
        try {
            String id = DBConnection.generateTwoWordID("PAYMENTID", "PAYMENT");
            if (id == null) {
                id = "PM001";
            }
            utx.begin();
            payment.setPaymentId(id);
            em.persist(payment);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
        return null;
    }

    public String addOrders(Orders order) {
        try {
            String id = DBConnection.generateID("ORDERID", "ORDERS");
            if (id == null) {
                id = "O001";
            }
            utx.begin();
            order.setOrderId(id);
            em.persist(order);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
        return null;
    }

    public String addDelivery(Delivery delivery) {
        try {
            String id = DBConnection.generateID("DELIVERYID", "DELIVERY");
            if (id == null) {
                id = "D001";
            }
            String trackingNumber = generateUniqueTrackingNumber();
            delivery.setTrackingNumber(trackingNumber);
            delivery.setDeliveryId(id);
            utx.begin();
            em.persist(delivery);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
        return null;
    }

    public String addOrderDetail(OrderDetail ODetail) {
        try {
            String id = DBConnection.generateTwoWordID("ORDERDETAILID", "ORDERDETAIL");
            if (id == null) {
                id = "OD001";
            }
            utx.begin();
            ODetail.setOrderDetailId(id);
            em.persist(ODetail);
            utx.commit();
            return id;
        } catch (Exception ex) {
            System.out.println(ex.getMessage());
        }
        return null;
    }

    public String generateUniqueTrackingNumber() {
        String trackingNumber;
        boolean isUnique;

        do {
            // Generate a random tracking number in the format TRK + 9 random digits
            trackingNumber = "TRK" + generateRandomNumber(9);

            // Check if the tracking number already exists in the database
            isUnique = isTrackingNumberUnique(trackingNumber);

        } while (!isUnique);  // Repeat the process until it's unique

        return trackingNumber;
    }

    private boolean isTrackingNumberUnique(String trackingNumber) {
        String jpql = "SELECT COUNT(d) FROM Delivery d WHERE d.TrackingNumber = :trackingNumber";
        TypedQuery<Long> query = em.createQuery(jpql, Long.class);
        query.setParameter("trackingNumber", trackingNumber);

        Long count = query.getSingleResult();
        return count == 0;  // If the count is 0, the tracking number is unique
    }

    private String generateRandomNumber(int digits) {
        Random random = new Random();
        StringBuilder number = new StringBuilder();

        // Generate the random number
        for (int i = 0; i < digits; i++) {
            number.append(random.nextInt(10));  // Generate a digit between 0 and 9
        }

        return number.toString();
    }
}
