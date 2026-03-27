/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.sporty.dao.*;
import com.sporty.model.*;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;
import java.util.List;

/**
 *
 * @author LENOVO IDEAPAD
 */
@WebServlet(name = "ProductDetailServlet", urlPatterns = {"/ProductDetail"})
public class ProductDetailServlet extends HttpServlet {
    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx; 
@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        //get product Detail
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("Message") != null) {
            String msg = (String) session.getAttribute("Message");
            request.setAttribute("Message", msg);
            session.removeAttribute("Message"); // optional, if you want it shown only once
        }
        String id = request.getParameter("id");
        ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(id);
    
        //get product comment
        CommentDAO commentDAO = new CommentDAO(em,utx);
        List<Comment> commentList = commentDAO.getProductComment(id);
        
        //get Suggest product
        List<Product> SuggestProduct =  productDAO.getProductsByCategory(product.getCategory());
        request.setAttribute("product",product);
        request.setAttribute("commentList",commentList);
        if(SuggestProduct.size() <= 1){
            List<Product> OtherProduct =  productDAO.getAllProducts();
            request.setAttribute("suggestProduct",OtherProduct);
        }else{
            request.setAttribute("suggestProduct",SuggestProduct);
        }
        request.getRequestDispatcher("ProductDetail.jsp").forward(request,response);
        response.sendRedirect("ProductDetail.jsp");
    }
}
