package com.sporty.controller;

import com.sporty.dao.UserDAO;
import com.sporty.model.Address;
import com.sporty.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/UserEdit")
public class UserEdit extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        try {
            // Get parameters from form
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String street = request.getParameter("street");
            String city = request.getParameter("city");
            String state = request.getParameter("state");
            String postalCode = request.getParameter("postalCode");
            String country = request.getParameter("country");
            String phoneNumber = request.getParameter("phoneNumber");

            // Check if the email already exists, excluding the current user's email
            boolean emailChange = false;
            if(!email.equals(user.getEmail())){
                emailChange = true;
            }
            
            if (emailChange && userDAO.CheckEmail(email,user.getUserId())) {
                request.setAttribute("emailError", "Email already exists. Please use a different email.");
                request.getRequestDispatcher("UserProfile.jsp").forward(request, response);
            }else{
            
            // Update user basic info
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);

            // Handle address
            Address address = user.getAddress();
            if (address == null) {
                address = new Address();
                user.setAddress(address);
            }

            boolean isNewAddress = (address.getAddressId() == null || address.getAddressId().isEmpty());

            address.setStreet(street);
            address.setCity(city);
            address.setState(state);
            address.setPostalCode(postalCode);
            address.setCountry(country);
            address.setPhoneNumber(phoneNumber);

            // Update or create address in DB
            String addressId = userDAO.updateOrCreateAddress(address);
            if (addressId != null && !addressId.isEmpty()) {
                address.setAddressId(addressId);

                // Link address ID to user if new
                if (isNewAddress) {
                    userDAO.updateAddressId(user.getUserId(), addressId);
                }
            } else {
                throw new SQLException("Address update failed. Returned address ID is null or empty.");
            }

            // Update user info in DB
            userDAO.EditUser(user);

            // Update session user object
            session.setAttribute("user", user);

            // Redirect to UserProfile.jsp without any error message
            response.sendRedirect("UserProfile.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("UserProfile.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("UserProfile.jsp");
        }
    }
}
