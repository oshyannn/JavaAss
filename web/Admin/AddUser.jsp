<%@page import="com.sporty.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Add Users</title>
        <style>
            :root {
                --primary-color: #4CAF50;
                --primary-hover: #45a049;
                --text-color: #333;
                --light-gray: #f5f5f5;
                --medium-gray: #ddd;
                --dark-gray: #555;
                --white: #fff;
                --border-radius: 8px;
                --box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
                --transition: all 0.3s ease;
            }

            /* Updated Navigation Bar Styles */
            .nav-container {
                width: 100%;
                background-color: #2c3e50;
                padding: 24px 0;
                position: sticky;
                top: 0;
                z-index: 1000;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            .nav-center {
                max-width: 1200px;
                margin: 0 auto;
                display: flex;
                justify-content: center;
            }

            .nav-links {
                display: flex;
                gap: 15px;
                padding: 0 20px;
            }

            .nav-links a {
                color: white;
                text-decoration: none;
                padding: 10px 20px;
                border-radius: 4px;
                transition: all 0.3s ease;
                font-size: 16px;
                white-space: nowrap;
            }

            .nav-links a:hover {
                background-color: #34495e;
                transform: translateY(-2px);
            }

            .nav-links a.active {
                background-color: #3498db;
                font-weight: bold;
            }

            body {
                font-family: 'Segoe UI', Arial, sans-serif;
                background-color: var(--light-gray);
                margin: 0;
                padding: 0;
                color: var(--text-color);
                line-height: 1.6;
            }

            .main-content {
                padding: 20px;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: calc(100vh - 70px); /* Account for navbar height */
            }

            .form-container {
                background-color: var(--white);
                border-radius: var(--border-radius);
                box-shadow: var(--box-shadow);
                width: 90%;
                max-width: 900px;
                padding: 60px;
                position: relative;
                margin: 20px 0;
            }

            h1 {
                color: var(--text-color);
                text-align: center;
                margin: 0 0 30px 0;
                padding-bottom: 15px;
                border-bottom: 2px solid var(--primary-color);
                font-size: 28px;
                font-weight: bold;

            }

            .form-content {
                display: flex;
                flex-wrap: wrap;
                gap: 30px;
            }

            .form-section {
                flex: 1;
                min-width: 300px;
            }

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 20px;
                margin-bottom: 30px;
            }

            .form-group {
                margin-bottom: 20px;
            }

            label {
                display: block;
                margin-bottom: 8px;
                font-weight: 600;
                color: var(--dark-gray);
                font-size: 14px;
            }

            input[type="text"],
            input[type="password"],
            input[type="email"],
            select,
            textarea {
                width: 100%;
                padding: 12px 15px;
                border: 1px solid var(--medium-gray);
                border-radius: var(--border-radius);
                box-sizing: border-box;
                font-size: 15px;
                transition: var(--transition);
            }

            input[type="text"]:focus,
            input[type="password"]:focus,
            input[type="email"]:focus,
            select:focus,
            textarea:focus {
                outline: none;
                border-color: var(--primary-color);
                box-shadow: 0 0 0 2px rgba(76, 175, 80, 0.2);
            }

            .role-container {
                display: flex;
                align-items: center;
                gap: 15px;
                margin-bottom: 30px;
            }

            .role-field {
                flex: 0 0 200px;
            }

            .submit-container {
                text-align: right;
                margin-top: 20px;
            }

            input[type="submit"] {
                background-color: var(--primary-color);
                color: var(--white);
                padding: 12px 30px;
                border: none;
                border-radius: 30px;
                cursor: pointer;
                font-size: 15px;
                font-weight: 600;
                transition: var(--transition);
                display: inline-block;
                letter-spacing: 0.5px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }

            input[type="submit"]:hover {
                background-color: var(--primary-hover);
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            }

            .toast {
                position: fixed;
                top: 80px; /* Adjusted to account for navbar */
                left: 50%;
                transform: translateX(-50%);
                background-color: #4BB543;
                color: white;
                padding: 15px 30px;
                border-radius: 8px;
                box-shadow: 0px 0px 10px #00000033;
                font-weight: bold;
                font-size: 16px;
                z-index: 1000;
                animation: fadeOut 4s forwards;
            }

            @keyframes fadeOut {
                0% {
                    opacity: 1;
                }
                80% {
                    opacity: 1;
                }
                100% {
                    opacity: 0;
                    display: none;
                }
            }

            @media (max-width: 768px) {
                .form-grid {
                    grid-template-columns: 1fr;
                }

                .form-container {
                    padding: 30px 20px;
                }

                .role-container {
                    flex-direction: column;
                    align-items: flex-start;
                }

                .role-field {
                    width: 100%;
                }

                .nav-links {
                    flex-wrap: wrap;
                    justify-content: center;
                    gap: 10px;
                    padding: 10px;
                }

                .nav-links a {
                    padding: 8px 12px;
                    font-size: 14px;
                }
            }
        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>
    <body>
        <%
            User user = (User) session.getAttribute("user");
        %>
        <!-- Updated Navigation Bar -->
        <div class="nav-container">
            <div class="nav-center">
                <div class="nav-links">
                    <a href="../Home.jsp" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        <i class="fas fa-exchange-alt"></i><span> User Mode</span>
                    </a>
                    <%if (user.getRole().equals("Admin")) {%>
                    <a href="SalesReport" class="${param.activePage == 'salesreport' ? 'active' : ''}">
                        Sales Report
                    </a>
                    <%}%>
                    <a href="AddProduct.jsp" class="${param.activePage == 'addproduct' ? 'active' : ''}">
                        Add Product
                    </a>
                    <a href="AddUser.jsp" class="${param.activePage == 'adduser' ? 'active' : ''}">
                        Add User
                    </a>
                    <a href="ProductList" class="${param.activePage == 'productlist' ? 'active' : ''}">
                        Product List
                    </a>
                    <a href="UserList" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        User List
                    </a>
                    <a href="staffdeliverystatus" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        Shipment
                    </a>
                    <a href="Profile?id=<%=user.getUserId()%>&mode=profile" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        Profile
                    </a>
                    

                    <a href="../Logout" class="${param.activePage == 'userlist' ? 'active' : ''}">
                        <i class="fas fa-sign-out-alt"></i><span>Logout</span>
                    </a>
                </div>
            </div>
        </div>

        <div class="main-content">
            <div class="form-container">            
                <h1>Add User</h1>
                <% String message = (String) request.getAttribute("successMessage"); %>
                <% if (message != null) {%>
                <div id="toast" class="toast">
                    ✅ <%= message%>
                </div>
                <% }%>
                <form action="AddUser" method="post">
                    <div class="form-content">
                        <div class="form-section">
                            <div class="form-grid">
                                <div class="form-group">
                                    <label for="firstName">First Name</label>
                                    <input type="text" id="firstName" name="firstName" required placeholder="Enter first name">
                                </div>

                                <div class="form-group">
                                    <label for="lastName">Last Name</label>
                                    <input type="text" id="lastName" name="lastName" required placeholder="Enter last name">
                                </div>

                                <div class="form-group">
                                    <label for="password">Password</label>
                                    <input type="password" id="password" name="password" required placeholder="Create password">
                                </div>

                                <div class="form-group">
                                    <label for="email">Email Address</label>
                                    <input type="email" id="email" name="email" required placeholder="Enter email address">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="role-container">
                        <label>Role:</label>
                        <div class="role-field">
                            <select name="role" id="role">
                                <option value="Member">Member</option>
                                <option value="Staff">Staff</option>
                                <option value="Admin">Administrator</option>
                            </select>
                        </div>
                    </div>

                    <div class="submit-container">
                        <input type="submit" value="Add User">
                    </div>
                </form>
            </div>
        </div>
    </body>
</html>