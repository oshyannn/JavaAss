package com.sporty.controller;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
import com.sporty.dao.CartDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.sporty.dao.UserDAO;
import com.sporty.model.User;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.UserTransaction;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(urlPatterns = {"/SignUp"})
public class SignUp extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        boolean success = false;
        String firstName = request.getParameter("firstname");
        String lastName = request.getParameter("lastname");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String role = "Member";
        String id = null;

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
            response.sendRedirect("Login.jsp");
        } else {
            request.setAttribute("Failed", true);
            request.getRequestDispatcher("SignUp.jsp").forward(request, response);
        }
    }
}
