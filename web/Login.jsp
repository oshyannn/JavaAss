<%-- 
    Document   : Login
    Created on : Mar 23, 2025, 1:15:34 AM
    Author     : LENOVO IDEAPAD
--%>

<%@page import="com.sporty.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <%
        User user = (User) session.getAttribute("user");
        if (user != null) {
            response.sendRedirect("Home.jsp");
        }
    %>
    <%
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        response.setHeader("Pragma", "no-cache"); // HTTP 1.0
        response.setDateHeader("Expires", 0); // Proxies
    %>
    <head>
        <meta charset="UTF-8">
        <title>User Login</title>

        <!-- Font Awesome for icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', sans-serif;
            }

            body {
                background: url('Image/bg1a.png') no-repeat center center fixed;
                background-size: 100%;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                animation: fadeInBody 1s ease-in;
            }

            @keyframes fadeInBody {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }

            .login-container {
                background: rgba(255, 255, 255, 0.3);
                backdrop-filter: blur(8px);
                padding: 40px 30px;
                border-radius: 10px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
                width: 100%;
                max-width: 400px;
                margin-left: 40%;
                animation: slideUp 1s ease forwards;
                opacity: 0;
            }

            @keyframes slideUp {
                from {
                    transform: translateY(40px);
                    opacity: 0;
                }
                to {
                    transform: translateY(0);
                    opacity: 1;
                }
            }

            .logo-container {
                text-align: center;
                margin-bottom: 1%;
            }

            .logo-container img {
                max-width: 60%;
                height: 90%;
                animation: fadeInLogo 1.2s ease-in;
            }

            @keyframes fadeInLogo {
                from {
                    opacity: 0;
                    transform: scale(0.9);
                }
                to {
                    opacity: 1;
                    transform: scale(1);
                }
            }

            .icon-container {
                text-align: center;
                margin-bottom: 10px;
                animation: fadeInUserIcon 1.3s ease-in;
            }

            .icon-container i {
                font-size: 300%;
                color: #007BFF;
            }

            @keyframes fadeInUserIcon {
                from {
                    opacity: 0;
                    transform: scale(0.8);
                }
                to {
                    opacity: 1;
                    transform: scale(1);
                }
            }

            h2 {
                text-align: center;
                margin-bottom: 25px;
                color: #333;
                animation: fadeInText 1.4s ease-in;
            }

            @keyframes fadeInText {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }

            form {
                display: flex;
                flex-direction: column;
                animation: fadeInForm 1.6s ease-in;
            }

            @keyframes fadeInForm {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .input-group {
                position: relative;
                margin-bottom: 20px;
            }

            .input-group i {
                position: absolute;
                top: 50%;
                left: 10px;
                transform: translateY(-50%);
                color: #aaa;
                transition: color 0.3s;
            }

            .input-group input {
                padding: 10px 10px 10px 35px;
                width: 100%;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
                transition: border 0.3s;
            }

            .input-group input:focus {
                border: 1px solid #007BFF;
                outline: none;
            }

            input[type="submit"] {
                padding: 12px;
                background-color: #007BFF;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 16px;
                font-weight: bold;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }

            input[type="submit"]:hover {
                background-color: #0056b3;
                transform: scale(1.03);
            }

            .error {
                display: none;
                color: red;
                margin-bottom: 15px;
                font-size: 14px;
                text-align: center;
            }

            .register-link {
                margin-top: 20px;
                text-align: center;
                font-size: 14px;
                animation: fadeInText 2s ease-in;
            }

            .register-link a {
                text-decoration: underline;
                color: #007BFF;
                transition: color 0.3s;
            }

            .register-link a:hover {
                color: #0056b3;
            }
        </style>
    </head>
    <body>
        
        <div class="login-container">
            <!-- LOGO -->
            <a href="Home" style="color: #2196F3; text-decoration: none; font-size: 20px; font-weight: bold;">Back</a>
            <div class="logo-container">
                <img src="Image/OKLOGOO.png" alt="OK Logo">
            </div>

            <!-- USER ICON -->
            <div class="icon-container">
                <i class="far fa-user-circle"></i>
            </div>

            <!-- TITLE -->
            <h2>User Login</h2>

            <!-- FORM -->
            <form action="Login" method="POST">
                <label></label>
                <div class="input-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Enter your email" value="<%= request.getParameter("email") != null ? request.getParameter("email") : ""%>" required>
                </div>

                <label></label>
                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Enter your password" required>
                </div>

                <input type="submit" value="LOGIN">
            </form>
            <% Boolean loginFailed = (Boolean) request.getAttribute("loginFailed");%>
            <!-- ERROR MESSAGE -->
            <div class="error" id="errorMsg" style="<%= (loginFailed != null && loginFailed) ? "display:block;" : "display:"%>">
                ❌ Invalid email or password.
            </div>

            <!-- REGISTER LINK -->
            <div class="register-link">
                Don't have an account? 
                <a href="SignUp.jsp">Sign Up here</a>
            </div>
        </div>

    </body>
    <script>
        window.addEventListener("pageshow", function (event) {
            if (event.persisted) {
                // If page was loaded from back-forward cache, reload it
                window.location.reload();
            }
        });
    </script>
</html>