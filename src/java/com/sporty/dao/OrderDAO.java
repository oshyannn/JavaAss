package com.sporty.dao;

import com.sporty.model.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.io.InputStream;

public class OrderDAO {

    public List<OrderDetail> getOrderDetailsByUser(String userId) throws SQLException {
        List<OrderDetail> orderDetails = new ArrayList<>();

        // Fixed SQL: Join ORDERDETAIL → ORDERS → PRODUCTS
        String sql = "SELECT od.ORDERDETAILID, od.QUANTITY, od.TOTALPRICE, p.PRODUCTIMAGE, p.PRODUCTNAME, d.DELIVERYSTATUS FROM ORDERDETAIL od JOIN ORDERS o ON od.ORDERID = o.ORDERID JOIN PRODUCTS p ON od.PRODUCTID = p.PRODUCTID JOIN DELIVERY d ON od.DELIVERYID = d.DELIVERYID WHERE o.USER_ID = ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                // 1. Create OrderDetail and set basic fields
                OrderDetail detail = new OrderDetail();
                detail.setQuantity(rs.getInt("QUANTITY"));
                detail.setTotalPrice(rs.getDouble("TOTALPRICE"));
                detail.setOrderDetailId(rs.getString("ORDERDETAILID"));

                // 2. Create and populate Product
                Product product = new Product();
                product.setProductName(rs.getString("PRODUCTNAME"));
                InputStream imageStream = rs.getBinaryStream("PRODUCTIMAGE");
                product.setProductImage(imageStream);
                detail.setProduct(product);

                Delivery delivery = new Delivery();
                delivery.setDeliveryStatus(rs.getString("DELIVERYSTATUS"));
                detail.setDelivery(delivery);
                
                orderDetails.add(detail);

            }
        } catch (Exception e) {

        }
        return orderDetails;
    }
    
    public boolean updateDeliveryStatus(String deliveryId, String newStatus) {
        boolean isUpdated = false;

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "UPDATE DELIVERY SET DELIVERYSTATUS = ? WHERE DELIVERYID = ?";

            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setString(2, deliveryId);

            int rows = pstmt.executeUpdate(); // actually execute the query

            isUpdated = rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return isUpdated;
    }
}
