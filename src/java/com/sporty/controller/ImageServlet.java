/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.sporty.controller;
import com.sporty.dao.DBConnection;
import java.io.*;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/getImage")
public class ImageServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String imageName = request.getParameter("name");
        String query = "SELECT PRODUCTIMAGE FROM products WHERE productId = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {

            pstmt.setString(1, imageName);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                InputStream is = rs.getBinaryStream("PRODUCTIMAGE");
                if (is != null) {
                    response.setContentType("image/png"); // or "image/jpeg"
                    OutputStream os = response.getOutputStream();
                    byte[] buffer = new byte[4096];
                    int bytesRead;

                    while ((bytesRead = is.read(buffer)) != -1) {
                        os.write(buffer, 0, bytesRead);
                    }

                    os.flush();
                    os.close();
                    is.close();
                } else {
                    // Serve a default image from your project folder
                    String defaultImagePath = getServletContext().getRealPath("/image/noProduct.png"); // Adjust the path if needed
                    File defaultImage = new File(defaultImagePath);

                    if (defaultImage.exists()) {
                        response.setContentType("image/png"); // or "image/jpeg" if it's a JPG
                        try (FileInputStream fis = new FileInputStream(defaultImage);
                             OutputStream os = response.getOutputStream()) {

                            byte[] buffer = new byte[4096];
                            int bytesRead;
                            while ((bytesRead = fis.read(buffer)) != -1) {
                                os.write(buffer, 0, bytesRead);
                            }

                            os.flush();
                        }
                    } else {
                        response.sendError(HttpServletResponse.SC_NOT_FOUND, "Default image not found.");
                    }
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Image not found");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
