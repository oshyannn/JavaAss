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
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "UserDetailUpdate", urlPatterns = {"/Admin/UserDetailUpdate"})
public class UserDetailUpdate extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userId = req.getParameter("UserId");
        String role = req.getParameter("Role");
        String firstName = req.getParameter("FirstName");
        String lastName = req.getParameter("LastName");
        String email = req.getParameter("Email");
        String phoneNumber = req.getParameter("PhoneNumber");
        String addressId = req.getParameter("AddressId");
        String street = req.getParameter("Street");
        String city = req.getParameter("City");
        String state = req.getParameter("State");
        String postalCode = req.getParameter("PostalCode");
        String country = req.getParameter("Country");
        String returnUrl = req.getParameter("returnUrl");
        Address address;
        AddressDAO addressDAO = new AddressDAO(em, utx);
        UserDAO userDAO = new UserDAO();
        User user = userDAO.getUserById(userId);

        if (street.equals("")) {
            street = null;
        }
        if (city.equals("")) {
            city = null;
        }
        if (state.equals("")) {
            state = null;
        }
        if (postalCode.equals("")) {
            postalCode = null;
        }
        if (country.equals("")) {
            country = null;
        }
        if (phoneNumber.equals("")) {
            phoneNumber = null;
        }

        //Update for address table
        //if have addresdId and wan to edit phonenuber and address
        if (!addressId.equals("null")) {
            //doUpdate
            System.out.println("do Update");
            address = new Address(addressId, street, city, state, postalCode, country, phoneNumber);

            addressDAO.UpdateAddress(addressId, street, city, state, postalCode, country);

            addressDAO.UpdatePhoneNumber(addressId, phoneNumber);

        }//else if no addressId and wan to add Address or phone number 
        else if (addressId.equals("null") && (street != null || phoneNumber != null)) {
            //do Add new address
            System.out.println("do add new");
            address = new Address(null, street, city, state, postalCode, country, phoneNumber);
            String newId = addressDAO.addAddress(address);
            if (newId != null) {
                userDAO.updateAddressId(userId, newId);
            }
        } else {
            System.out.println(addressId);
        }

        //Update for user table
        if (!email.equals(user.getEmail())) {
            Boolean isEmailDup = userDAO.checkEmailDup(email);
            if (!isEmailDup) {
                userDAO.updateUser(userId, firstName, lastName, email,role);
            } else {
                //display email dup 
            }
        } else {
            userDAO.updateUser(userId, firstName, lastName, email,role);
        }

        resp.sendRedirect(returnUrl);
    }
}
