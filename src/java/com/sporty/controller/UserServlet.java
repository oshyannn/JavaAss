package com.sporty.controller;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
import com.sporty.dao.CartDAO;
import java.io.IOException;
import java.io.PrintWriter;
import com.sporty.dao.UserDAO;
import com.sporty.model.User;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.transaction.UserTransaction;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(urlPatterns = {"/Admin/AddUser"})
public class UserServlet extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form data
        boolean success = false;
        String id = null;
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String role = request.getParameter("role");

        try {
            String salt = PasswordHash.generateSalt();
            String hashedPassword = PasswordHash.hashPassword(password, salt);
            // Create a new User objectx
            User user = new User(null, firstName, lastName, hashedPassword, salt, email, null, role, null, null);

            // Call DAO to insert user
            UserDAO userDAO = new UserDAO();
            id = userDAO.addUser(user);
            CartDAO cartDAO = new CartDAO(em, utx);
            if (id != null) {
                success = cartDAO.addCart(id);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        // Redirect to user list page
        if (id != null && success) {
            request.setAttribute("successMessage", "User added successfully!");
            request.getRequestDispatcher("AddUser.jsp").forward(request, response);
        } else {
            request.setAttribute("Failed", true);
            request.getRequestDispatcher("AddUser.jsp").forward(request, response);
        }
    }
}
