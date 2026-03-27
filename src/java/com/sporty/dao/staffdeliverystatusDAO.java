package com.sporty.dao;

import com.sporty.model.*;
import com.sporty.dao.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.io.InputStream;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

public class staffdeliverystatusDAO {

    public List<Object[]> getOrderDetails() {
        List<Object[]> items = new ArrayList<>();

        // SQL query to join ORDERS and DELIVERY tables
        String sql = "SELECT o.ORDERID, o.USER_ID, o.ORDERDATE, o.PAYMENTID, MAX(d.DELIVERYSTATUS) AS DELIVERYSTATUS, MAX(d.ESTIMATEDARRIVAL) AS ESTIMATEDARRIVAL FROM ORDERS o LEFT JOIN ORDERDETAIL od ON o.ORDERID = od.ORDERID LEFT JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID GROUP BY o.ORDERID, o.USER_ID, o.ORDERDATE, o.PAYMENTID ORDER BY o.ORDERID";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Orders order = new Orders();
                order.setOrderId(rs.getString("ORDERID"));
                order.setUser_Id(rs.getString("USER_ID"));
                java.sql.Date sqlOrderDate = rs.getDate("ORDERDATE");
                if (sqlOrderDate != null) {
                    LocalDate orderDate = sqlOrderDate.toLocalDate(); // Convert to LocalDate
                    LocalDateTime localOrderDateTime = orderDate.atStartOfDay(); // Combine with start time (00:00)
                    order.setOrderDate(localOrderDateTime);
                }
                order.setPaymentId(rs.getString("PAYMENTID"));

                Delivery delivery = new Delivery();
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                delivery.setEstimatedArrival(rs.getDate("ESTIMATEDARRIVAL"));

                Object[] row = new Object[]{order, delivery};
                items.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    public List<Object[]> getTracknumber(String TrackingNumber) {
        List<Object[]> items = new ArrayList<>();

        String sql = "SELECT o.ORDERID, o.USER_ID, o.ORDERDATE, o.PAYMENTID, MAX(d.DELIVERYSTATUS) AS DELIVERYSTATUS, MAX(d.ESTIMATEDARRIVAL) AS ESTIMATEDARRIVAL FROM ORDERS o LEFT JOIN ORDERDETAIL od ON o.ORDERID = od.ORDERID LEFT JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID WHERE d.TRACKINGNUMBER = ? GROUP BY o.ORDERID, o.USER_ID, o.ORDERDATE, o.PAYMENTID ORDER BY o.ORDERID";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, TrackingNumber);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                Orders order = new Orders();
                order.setOrderId(rs.getString("ORDERID"));
                order.setUser_Id(rs.getString("USER_ID"));
                java.sql.Date sqlOrderDate = rs.getDate("ORDERDATE");
                if (sqlOrderDate != null) {
                    LocalDate orderDate = sqlOrderDate.toLocalDate(); // Convert to LocalDate
                    LocalDateTime localOrderDateTime = orderDate.atStartOfDay(); // Combine with start time (00:00)
                    order.setOrderDate(localOrderDateTime);
                }
                order.setPaymentId(rs.getString("PAYMENTID"));

                Delivery delivery = new Delivery();
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                delivery.setEstimatedArrival(rs.getDate("ESTIMATEDARRIVAL"));

                Object[] row = new Object[]{order, delivery};
                items.add(row);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean updateDeliveryStatus(String orderId, String newStatus) {
        boolean isUpdated = false;

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "UPDATE DELIVERY SET DELIVERYSTATUS = ? WHERE DELIVERYID IN (SELECT DELIVERYID FROM ORDERDETAIL WHERE ORDERID = ?)";

            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setString(2, orderId);

            int rows = pstmt.executeUpdate(); // actually execute the query

            isUpdated = rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return isUpdated;
    }

}
