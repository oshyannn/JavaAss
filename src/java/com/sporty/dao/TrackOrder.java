/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sporty.dao;

import com.sporty.model.Address;
import com.sporty.model.Delivery;
import com.sporty.model.OrderDetail;
import com.sporty.model.Orders;
import com.sporty.model.Payment;
import com.sporty.model.Product;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TrackOrder {

    public List<Object[]> getOrderDetailsByUser(String userId) {//status=xx
        List<Object[]> orders = new ArrayList<>();
//payment
        String sql = "SELECT o.ORDERID, o.ORDERDATE, o.TOTALAMOUNT, o.SHIPPINGFEE, o.DISCOUNT, od.ORDERDETAILID, od.QUANTITY, od.TOTALPRICE, p.PRODUCTIMAGE, p.PRODUCTNAME, p.UNITPRICE, d.ESTIMATEDARRIVAL, d.DELIVERYSTATUS, a.STREET, a.CITY, a.STATE, a.POSTAL_CODE, a.COUNTRY, a.PHONE_NUMBER, pay.PAYMENTID, pay.PAYMENTSTATUS, pay.AMOUNT, pay.PAYMENTMETHOD FROM ORDERDETAIL od JOIN ORDERS o ON od.ORDERID = o.ORDERID JOIN PRODUCTS p ON od.PRODUCTID = p.PRODUCTID JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID JOIN ADDRESS a ON d.ADDRESS_ID = a.ADDRESS_ID JOIN PAYMENT pay ON o.PAYMENTID = pay.PAYMENTID WHERE o.USER_ID = ? AND d.DELIVERYSTATUS= 'Shipping'";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                System.out.println("looping");
                // 1. Create OrderDetail and set basic fields
                OrderDetail detail = new OrderDetail();
                detail.setOrderDetailId(rs.getString("OrderDetailId"));
                detail.setQuantity(rs.getInt("QUANTITY"));
                detail.setTotalPrice(rs.getDouble("TOTALPRICE"));

                // 2. Create and populate Product
                Product product = new Product();
                product.setProductName(rs.getString("PRODUCTNAME"));
                product.setUnitPrice(rs.getDouble("UNITPRICE")); // Added from SQL
                InputStream imageStream = rs.getBinaryStream("PRODUCTIMAGE");
                product.setProductImage(imageStream);
                detail.setProduct(product);

                // 3. Create and populate Delivery
                Delivery delivery = new Delivery();
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                Date estimatedArrival = rs.getDate("ESTIMATEDARRIVAL");
                delivery.setEstimatedArrival(estimatedArrival);

                // 4. Create and populate Address
                Address address = new Address();
                address.setStreet(rs.getString("STREET"));
                address.setCity(rs.getString("CITY"));
                address.setState(rs.getString("STATE"));
                address.setPostalCode(rs.getString("POSTAL_CODE"));
                address.setCountry(rs.getString("COUNTRY"));
                address.setPhoneNumber(rs.getString("PHONE_NUMBER"));

                Payment payment = new Payment();
                payment.setPaymentId(rs.getString("PAYMENTID"));
                payment.setPaymentstatus(rs.getString("PAYMENTSTATUS"));
                payment.setAmount(rs.getDouble("AMOUNT"));
                payment.setPaymentmethod(rs.getString("PAYMENTMETHOD"));

                Orders order = new Orders();
                order.setOrderId(rs.getString("ORDERID"));
                order.setOrderDate(rs.getTimestamp("ORDERDATE").toLocalDateTime());
                order.setTotalAmount(rs.getDouble("TOTALAMOUNT"));
                order.setShippingFee(rs.getDouble("SHIPPINGFEE"));
                order.setDiscount(rs.getDouble("DISCOUNT"));

                delivery.setAddress(address);

                detail.setDelivery(delivery);

                order.setPayment(payment);
//delivery那些data没有store inside order？
                // Now put all objects into an Object array
                Object[] row = new Object[]{order, detail, product, delivery, address, payment};

                orders.add(row);
                System.out.println("triger");
            }
        } catch (Exception e) {
            System.out.println("erororoer");
            System.out.println(e.getMessage());
            e.printStackTrace(); // optional, for debugging
        }
        System.out.println("comple");
        return orders;
    }

    public List<Object[]> getCompletedOrders(String userId) {//status=xx
        List<Object[]> orders = new ArrayList<>();
//payment
        String sql = "SELECT o.ORDERID, o.ORDERDATE, o.TOTALAMOUNT, o.SHIPPINGFEE, o.DISCOUNT, od.ORDERDETAILID, od.QUANTITY, od.TOTALPRICE, p.PRODUCTIMAGE, p.PRODUCTNAME, p.UNITPRICE, d.ESTIMATEDARRIVAL, d.DELIVERYSTATUS, a.STREET, a.CITY, a.STATE, a.POSTAL_CODE, a.COUNTRY, a.PHONE_NUMBER, pay.PAYMENTID, pay.PAYMENTSTATUS, pay.AMOUNT, pay.PAYMENTMETHOD FROM ORDERDETAIL od JOIN ORDERS o ON od.ORDERID = o.ORDERID JOIN PRODUCTS p ON od.PRODUCTID = p.PRODUCTID JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID JOIN ADDRESS a ON d.ADDRESS_ID = a.ADDRESS_ID JOIN PAYMENT pay ON o.PAYMENTID = pay.PAYMENTID WHERE o.USER_ID = ? AND d.DELIVERYSTATUS= 'Completed'";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                System.out.println("looping");
                // 1. Create OrderDetail and set basic fields
                OrderDetail detail = new OrderDetail();
                detail.setOrderDetailId(rs.getString("OrderDetailId"));
                detail.setQuantity(rs.getInt("QUANTITY"));
                detail.setTotalPrice(rs.getDouble("TOTALPRICE"));

                // 2. Create and populate Product
                Product product = new Product();
                product.setProductName(rs.getString("PRODUCTNAME"));
                product.setUnitPrice(rs.getDouble("UNITPRICE")); // Added from SQL
                InputStream imageStream = rs.getBinaryStream("PRODUCTIMAGE");
                product.setProductImage(imageStream);
                detail.setProduct(product);

                // 3. Create and populate Delivery
                Delivery delivery = new Delivery();
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                Date estimatedArrival = rs.getDate("ESTIMATEDARRIVAL");
                delivery.setEstimatedArrival(estimatedArrival);

                // 4. Create and populate Address
                Address address = new Address();
                address.setStreet(rs.getString("STREET"));
                address.setCity(rs.getString("CITY"));
                address.setState(rs.getString("STATE"));
                address.setPostalCode(rs.getString("POSTAL_CODE"));
                address.setCountry(rs.getString("COUNTRY"));
                address.setPhoneNumber(rs.getString("PHONE_NUMBER"));

                Payment payment = new Payment();
                payment.setPaymentId(rs.getString("PAYMENTID"));
                payment.setPaymentstatus(rs.getString("PAYMENTSTATUS"));
                payment.setAmount(rs.getDouble("AMOUNT"));
                payment.setPaymentmethod(rs.getString("PAYMENTMETHOD"));

                Orders order = new Orders();
                order.setOrderId(rs.getString("ORDERID"));
                order.setOrderDate(rs.getTimestamp("ORDERDATE").toLocalDateTime());
                order.setTotalAmount(rs.getDouble("TOTALAMOUNT"));
                order.setShippingFee(rs.getDouble("SHIPPINGFEE"));
                order.setDiscount(rs.getDouble("DISCOUNT"));

                delivery.setAddress(address);

                detail.setDelivery(delivery);

                order.setPayment(payment);
//delivery那些data没有store inside order？
                // Now put all objects into an Object array
                Object[] row = new Object[]{order, detail, product, delivery, address, payment};

                orders.add(row);
                System.out.println("triger");
            }
        } catch (Exception e) {
            System.out.println("erororoer");
            System.out.println(e.getMessage());
            e.printStackTrace(); // optional, for debugging
        }
        System.out.println("comple");
        return orders;
    }

    public List<OrderDetail> getOrderDetailsByUsers(String userId) throws SQLException {
        List<OrderDetail> orderDetails = new ArrayList<>();

        String sql = "SELECT od.ORDERDETAILID, od.QUANTITY, od.TOTALPRICE, p.PRODUCTIMAGE, p.DESCRIPTION, p.PRODUCTNAME, p.UNITPRICE, d.ESTIMATEDARRIVAL,d.DELIVERYID, d.DELIVERYSTATUS, d.TRACKINGNUMBER, d.RECIPIENTNAME, a.STREET, a.CITY, a.STATE, a.POSTAL_CODE, a.COUNTRY, a.PHONE_NUMBER FROM ORDERDETAIL od JOIN ORDERS o ON od.ORDERID = o.ORDERID JOIN PRODUCTS p ON od.PRODUCTID = p.PRODUCTID JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID JOIN ADDRESS a ON d.ADDRESS_ID = a.ADDRESS_ID WHERE o.USER_ID = ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                OrderDetail detail = new OrderDetail();
                detail.setOrderDetailId(rs.getString("ORDERDETAILID"));
                detail.setQuantity(rs.getInt("QUANTITY"));
                detail.setTotalPrice(rs.getDouble("TOTALPRICE"));

                Product product = new Product();
                product.setProductName(rs.getString("PRODUCTNAME"));
                product.setDesciption(rs.getString("DESCRIPTION"));
                product.setUnitPrice(rs.getDouble("UNITPRICE"));
                InputStream imageStream = rs.getBinaryStream("PRODUCTIMAGE");
                product.setProductImage(imageStream);
                detail.setProduct(product);

                Delivery delivery = new Delivery();
                delivery.setDeliveryId(rs.getString("DELIVERYID"));
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                delivery.setTrackingNumber(rs.getString("TRACKINGNUMBER"));
                delivery.setRecipientName(rs.getString("RECIPIENTNAME"));
                Date estimatedArrival = rs.getDate("ESTIMATEDARRIVAL");
                delivery.setEstimatedArrival(estimatedArrival);

                Address address = new Address();
                address.setStreet(rs.getString("STREET"));
                address.setCity(rs.getString("CITY"));
                address.setState(rs.getString("STATE"));
                address.setPostalCode(rs.getString("POSTAL_CODE"));
                address.setCountry(rs.getString("COUNTRY"));
                address.setPhoneNumber(rs.getString("PHONE_NUMBER"));

                delivery.setAddress(address);

                detail.setDelivery(delivery);

                orderDetails.add(detail);

            }
        } catch (Exception e) {

        }
        return orderDetails;
    }

    public List<Object[]> getOrderDetailsByOrderID(String OrderID) {
        List<Object[]> object = new ArrayList<>();

        String sql = "SELECT o.ORDERID,o.TOTALAMOUNT , od.ORDERDETAILID, od.QUANTITY, od.TOTALPRICE, p.PRODUCTID, p.PRODUCTIMAGE, p.DESCRIPTION, p.PRODUCTNAME, p.UNITPRICE, d.ESTIMATEDARRIVAL,d.DELIVERYID, d.DELIVERYSTATUS, d.TRACKINGNUMBER, d.RECIPIENTNAME, a.STREET, a.CITY, a.STATE, a.POSTAL_CODE, a.COUNTRY, a.PHONE_NUMBER FROM ORDERDETAIL od JOIN ORDERS o ON od.ORDERID = o.ORDERID JOIN PRODUCTS p ON od.PRODUCTID = p.PRODUCTID JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID JOIN ADDRESS a ON d.ADDRESS_ID = a.ADDRESS_ID WHERE o.ORDERID = ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, OrderID);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                Orders orders = new Orders();
                orders.setOrderId(rs.getString("ORDERID"));
                orders.setTotalAmount(rs.getDouble("TOTALAMOUNT"));

                OrderDetail detail = new OrderDetail();
                detail.setOrderDetailId(rs.getString("ORDERDETAILID"));
                detail.setQuantity(rs.getInt("QUANTITY"));
                detail.setTotalPrice(rs.getDouble("TOTALPRICE"));

                Product product = new Product();
                product.setProductId(rs.getString("PRODUCTID"));
                product.setProductName(rs.getString("PRODUCTNAME"));
                product.setDesciption(rs.getString("DESCRIPTION"));
                product.setUnitPrice(rs.getDouble("UNITPRICE"));
                InputStream imageStream = rs.getBinaryStream("PRODUCTIMAGE");
                product.setProductImage(imageStream);
                detail.setProduct(product);

                Delivery delivery = new Delivery();
                delivery.setDeliveryId(rs.getString("DELIVERYID"));
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                delivery.setTrackingNumber(rs.getString("TRACKINGNUMBER"));
                delivery.setRecipientName(rs.getString("RECIPIENTNAME"));
                Date estimatedArrival = rs.getDate("ESTIMATEDARRIVAL");
                delivery.setEstimatedArrival(estimatedArrival);

                Address address = new Address();
                address.setStreet(rs.getString("STREET"));
                address.setCity(rs.getString("CITY"));
                address.setState(rs.getString("STATE"));
                address.setPostalCode(rs.getString("POSTAL_CODE"));
                address.setCountry(rs.getString("COUNTRY"));
                address.setPhoneNumber(rs.getString("PHONE_NUMBER"));

                delivery.setAddress(address);

                detail.setDelivery(delivery);

                Object[] row = new Object[]{orders, detail, product, delivery, address};
                object.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return object;
    }

    public boolean UpdateOrderDetailCommentId(String CommentId, String orderDetailId) {
        String sql = "UPDATE ORDERDETAIL SET COMMENTID = ? WHERE ORDERDETAILID  = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, CommentId);
            stmt.setString(2, orderDetailId);
            stmt.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public String getCommentIdByOrderDetailId(String orderDetailId) {
        String sql = "SELECT COMMENTID FROM ORDERDETAIL WHERE ORDERDETAILID = ? AND COMMENTID IS NOT NULL";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, orderDetailId);
            ResultSet rs = stmt.executeQuery();
             while (rs.next()) {
                return rs.getString("COMMENTID")+"_"+orderDetailId;
             }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
