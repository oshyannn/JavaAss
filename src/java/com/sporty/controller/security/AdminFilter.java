/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller.security;

import com.sporty.model.User;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebFilter("/Admin/*") // intercept URLs like /admin/dashboard.jsp
public class AdminFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpSession session = req.getSession(false);
        User user = null;
        if (session != null) {
            user = (User) session.getAttribute("user");
            if (user != null) {
                if ("Admin".equals(user.getRole())||"Staff".equals(user.getRole())) {
                    chain.doFilter(request, response); // User is admin, continue
                } else {
                    ((HttpServletResponse) response).sendRedirect("/GUIASS/no-permission.jsp");
                }
            } else {
                ((HttpServletResponse) response).sendRedirect("/GUIASS/Login.jsp");
            }

        } else {
            ((HttpServletResponse) response).sendRedirect("/GUIASS/Login.jsp");
        }
    }
}
