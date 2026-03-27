/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import com.sporty.dao.UserDAO;
import com.sporty.model.User;
import jakarta.servlet.ServletConfig;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "Login", urlPatterns = {"/Login"})
public class Login extends HttpServlet {
    @Override
     protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         HttpSession session = request.getSession();
         User sessionUser = (User) session.getAttribute("user");
        if (sessionUser != null) {
            response.sendRedirect("Home.jsp");
        }else{
            response.sendRedirect("Login.jsp");
        }
     }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form data
        String inputEmail = request.getParameter("email");
        String inputPassword = request.getParameter("password");
        String password = null;
        String salt = null;
        HttpSession session = request.getSession();

        User user = new User();
        try {
            UserDAO userDAO = new UserDAO();
            user = userDAO.getUserByEmail(inputEmail.trim());
            if (user != null) {
                salt = user.getPassSalt();
                password = user.getPassword();

                //do it later 
                boolean match = PasswordHash.verifyPassword(inputPassword, password, salt);
                if (match) {
                    request.removeAttribute("loginFailed");
                    session.setAttribute("user", user);
                    String role = user.getRole();
                    if(role.equals("Admin")||role.equals("Staff")){
                        response.sendRedirect("Admin/SalesReport");
                    }else{
                        response.sendRedirect("Home.jsp");
                    }
                } else {
                    System.out.print("Wrong login");
                    request.setAttribute("loginFailed", true);
                    request.getRequestDispatcher("Login.jsp").forward(request, response);
                }
            } else {
                System.out.print("Wrong login");
                request.setAttribute("loginFailed", true);
                request.getRequestDispatcher("Login.jsp").forward(request, response);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

}
