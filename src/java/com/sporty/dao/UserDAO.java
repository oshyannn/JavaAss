package com.sporty.dao;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
import java.sql.*;
import com.sporty.model.User;
import com.sporty.model.Address;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
public class UserDAO {
    //Search user by email and get all user and create user done
    //Modify User havent do depends on how frontend work only know how to write the logic

//    public String getUserById(String userId){
//        String sql = "SELECT * FROM MEMBER WHERE USER_ID = ?";
//        try (Connection conn = DBConnection.getConnection();
//             PreparedStatement stmt = conn.prepareStatement(sql)){
//             
//            stmt.setString(1,userId);
//            ResultSet rs = stmt.executeQuery();
//             if(rs.next()) {
//                String firstName = rs.getString("FIRST_NAME");
//                String lastName = rs.getString("LAST_NAME");
//                return lastName + firstName;
//             }    
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return null;
//    }
    public boolean banUser(String id, String status) {
        String sql = "UPDATE MEMBER SET STATUS = ? WHERE USER_ID = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setString(2, id);
            stmt.executeUpdate();
            return true;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean updateUser(String id, String firstName, String lastName, String email, String role) {
        String query = "UPDATE MEMBER SET FIRST_NAME = ?, LAST_NAME = ?, EMAIL = ?, USER_ROLE = ? WHERE USER_ID = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, email);
            stmt.setString(4, role);
            stmt.setString(5, id); // Make sure the ID is not null

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0; // Return true if at least one row was updated
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    public boolean updateAddressId(String userId, String addressId) {
        boolean success = false;
        String sql = "UPDATE MEMBER SET ADDRESS_ID = ? WHERE USER_ID = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, addressId);
            stmt.setString(2, userId);
            stmt.executeUpdate();
            success = true;

        } catch (Exception e) {
            e.printStackTrace();
            success = false;
        }
        return success;
    }

    public User getUserById(String Id) {
        String sql = "SELECT u.*,a.* FROM MEMBER u LEFT JOIN ADDRESS a ON u.ADDRESS_ID = a.ADDRESS_ID WHERE USER_ID = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, Id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Address address = null;
                String addressId = rs.getString("ADDRESS_ID");
                if (addressId != null) {
                    address = new Address(
                            rs.getString("ADDRESS_ID"),
                            rs.getString("STREET"),
                            rs.getString("CITY"),
                            rs.getString("STATE"),
                            rs.getString("POSTAL_CODE"),
                            rs.getString("COUNTRY"),
                            rs.getString("PHONE_NUMBER")
                    );
                }

                User user = new User(
                        rs.getString("USER_ID"),
                        rs.getString("FIRST_NAME"),
                        rs.getString("LAST_NAME"),
                        rs.getString("PASSWORD"),
                        rs.getString("PASSSALT"),
                        rs.getString("EMAIL"),
                        address,
                        rs.getString("USER_ROLE"),
                        rs.getTimestamp("CREATEDAT"),
                        rs.getString("STATUS")
                );
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public User getUserByEmail(String email) {
        String sql = "SELECT u.*,a.* FROM MEMBER u LEFT JOIN ADDRESS a ON u.ADDRESS_ID = a.ADDRESS_ID WHERE EMAIL = ? AND STATUS != 'BAN'";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Address address = null;
                String addressId = rs.getString("ADDRESS_ID");
                if (addressId != null) {
                    address = new Address(
                            rs.getString("ADDRESS_ID"),
                            rs.getString("STREET"),
                            rs.getString("CITY"),
                            rs.getString("STATE"),
                            rs.getString("POSTAL_CODE"),
                            rs.getString("COUNTRY"),
                            rs.getString("PHONE_NUMBER")
                    );
                }

                User user = new User(
                        rs.getString("USER_ID"),
                        rs.getString("FIRST_NAME"),
                        rs.getString("LAST_NAME"),
                        rs.getString("PASSWORD"),
                        rs.getString("PASSSALT"),
                        rs.getString("EMAIL"),
                        address,
                        rs.getString("USER_ROLE"),
                        rs.getTimestamp("CREATEDAT"),
                        rs.getString("STATUS")
                );
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<User> searchUserByEmail(String email) {
        List<User> user_List = new ArrayList<>();
        String sql = "SELECT u.*,a.* FROM MEMBER u LEFT JOIN ADDRESS a ON u.ADDRESS_ID = a.ADDRESS_ID WHERE EMAIL LIKE ? AND STATUS != 'BAN'";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, "%" + email + "%");
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Address address = null;
                String addressId = rs.getString("ADDRESS_ID");
                if (addressId != null) {
                    address = new Address(
                            rs.getString("ADDRESS_ID"),
                            rs.getString("STREET"),
                            rs.getString("CITY"),
                            rs.getString("STATE"),
                            rs.getString("POSTAL_CODE"),
                            rs.getString("COUNTRY"),
                            rs.getString("PHONE_NUMBER")
                    );
                }
                User user = new User(
                        rs.getString("USER_ID"),
                        rs.getString("FIRST_NAME"),
                        rs.getString("LAST_NAME"),
                        rs.getString("PASSWORD"),
                        rs.getString("PASSSALT"),
                        rs.getString("EMAIL"),
                        address,
                        rs.getString("USER_ROLE"),
                        rs.getTimestamp("CREATEDAT"),
                        rs.getString("STATUS")
                );
                user_List.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user_List;
    }

    public List<User> getAllUser() {
        List<User> user_List = new ArrayList<>();
        String sql = "SELECT * FROM MEMBER ORDER BY (STATUS = 'Available') DESC";

        try (Connection conn = DBConnection.getConnection(); Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Address address = new Address();
                address.setAddressId(rs.getString("ADDRESS_ID"));
                User user = new User(
                        rs.getString("USER_ID"),
                        rs.getString("FIRST_NAME"),
                        rs.getString("LAST_NAME"),
                        rs.getString("PASSWORD"),
                        rs.getString("PASSSALT"),
                        rs.getString("EMAIL"),
                        address,
                        rs.getString("USER_ROLE"),
                        rs.getTimestamp("CREATEDAT"),
                        rs.getString("STATUS")
                );
                user_List.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user_List;
    }

    public String addUser(User user) {
        String query = "INSERT INTO MEMBER(USER_ID,FIRST_NAME,LAST_NAME,PASSWORD,PASSSALT,EMAIL,USER_ROLE,STATUS) VALUES(?,?,?,?,?,?,?,?)";
        boolean dupEmail = checkEmailDup(user.getEmail());
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(query)) {

            if (dupEmail) {
                System.out.printf("Error Email Duplicate for addstuff");
            } else {
                String id = DBConnection.generateID("USER_ID", "MEMBER");
                if (id == null) {
                    id = "M001";
                }
                stmt.setString(1, id);
                stmt.setString(2, user.getFirstName());
                stmt.setString(3, user.getLastName());
                stmt.setString(4, user.getPassword());
                stmt.setString(5, user.getPassSalt());
                stmt.setString(6, user.getEmail());
                stmt.setString(7, user.getRole());
                stmt.setString(8, user.getStatus());
                stmt.executeUpdate();
                return id;
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
            return null;
        }
        return null;
    }

    public boolean CheckEmail(String email, String userId) {
        String query = "SELECT * FROM MEMBER WHERE EMAIL = ? AND USER_ID != ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            stmt.setString(2, userId); // Exclude the current user's email by using their user ID
            ResultSet rs = stmt.executeQuery(); // Ensure ResultSet closes properly
            if (rs.next()) {
                return true; // If there's a result, return true (email exists for someone else)
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return false;
    }

    public boolean checkEmailDup(String email) {

        String query = "SELECT u.* FROM MEMBER u LEFT JOIN ADDRESS a ON u.ADDRESS_ID = a.id WHERE EMAIL = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) { // Ensure ResultSet closes properly
                return rs.next(); // If there's a result, return true (email exists)
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return false;
    }
    //for UserEdit.java edit fristName,lastName,email

    public void EditUser(User user) throws SQLException {
        String userSql = "UPDATE MEMBER SET FIRST_NAME = ?, LAST_NAME = ?, EMAIL = ? WHERE USER_ID = ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement stmt = conn.prepareStatement(userSql)) {

            stmt.setString(1, user.getFirstName());
            stmt.setString(2, user.getLastName());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getUserId()); // assuming getUserId() returns MEMBER_ID

            int rowsAffected = stmt.executeUpdate();
            if (rowsAffected == 0) {
                throw new SQLException("No user found with ID: " + user.getUserId());
            }

            // Update address ID if present
            if (user.getAddress() != null && user.getAddress().getAddressId() != null) {
                String addressRefSql = "UPDATE MEMBER SET ADDRESS_ID = ? WHERE USER_ID = ?";
                try (PreparedStatement addrStmt = conn.prepareStatement(addressRefSql)) {
                    addrStmt.setString(1, user.getAddress().getAddressId());
                    addrStmt.setString(2, user.getUserId());
                    addrStmt.executeUpdate();
                }
            }
        }
    }

    //create the address or edit the address
    public String updateOrCreateAddress(Address address) throws SQLException {
        String addressId = address.getAddressId();
        try (Connection conn = DBConnection.getConnection()) {

            boolean exists = false;
            if (addressId != null && !addressId.isEmpty()) {
                String checkSql = "SELECT 1 FROM ADDRESS WHERE ADDRESS_ID = ?";
                try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                    checkStmt.setString(1, addressId);
                    try (ResultSet rs = checkStmt.executeQuery()) {
                        exists = rs.next();
                    }
                }
            }

            if (!exists) {
                addressId = generateNextAddressID(conn);
                address.setAddressId(addressId);

                String insertSql = "INSERT INTO ADDRESS (ADDRESS_ID, STREET, CITY, STATE, POSTAL_CODE, COUNTRY, PHONE_NUMBER) "
                        + "VALUES (?, ?, ?, ?, ?, ?, ?)";
                try (PreparedStatement stmt = conn.prepareStatement(insertSql)) {
                    stmt.setString(1, addressId);
                    stmt.setString(2, address.getStreet());
                    stmt.setString(3, address.getCity());
                    stmt.setString(4, address.getState());
                    stmt.setString(5, address.getPostalCode());
                    stmt.setString(6, address.getCountry());
                    stmt.setString(7, address.getPhoneNumber());
                    stmt.executeUpdate();
                }
            } else {
                String updateSql = "UPDATE ADDRESS SET STREET = ?, CITY = ?, STATE = ?, POSTAL_CODE = ?, COUNTRY = ?, PHONE_NUMBER = ? "
                        + "WHERE ADDRESS_ID = ?";
                try (PreparedStatement stmt = conn.prepareStatement(updateSql)) {
                    stmt.setString(1, address.getStreet());
                    stmt.setString(2, address.getCity());
                    stmt.setString(3, address.getState());
                    stmt.setString(4, address.getPostalCode());
                    stmt.setString(5, address.getCountry());
                    stmt.setString(6, address.getPhoneNumber());
                    stmt.setString(7, addressId);
                    stmt.executeUpdate();
                }
            }
        }
        return addressId;
    }

    //generate the new Address ID
    private String generateNextAddressID(Connection conn) throws SQLException {
        String prefix = "A";
        int maxNumber = 0;

        String sql = "SELECT ADDRESS_ID FROM ADDRESS";
        try (PreparedStatement stmt = conn.prepareStatement(sql); ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                String id = rs.getString("ADDRESS_ID");
                if (id != null && id.startsWith(prefix)) {
                    try {
                        int num = Integer.parseInt(id.substring(prefix.length()));
                        if (num > maxNumber) {
                            maxNumber = num;
                        }
                    } catch (NumberFormatException e) {
                        // Ignore Illegal Id
                    }
                }
            }
        }

        return String.format("%s%03d", prefix, maxNumber + 1);
    }
}
