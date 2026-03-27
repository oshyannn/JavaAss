<%-- 
    Document   : UserList
    Created on : Apr 3, 2025, 3:43:36 PM
    Author     : LENOVO IDEAPAD
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.sporty.model.User"%>
<!DOCTYPE html>
<html>
    <head>
        <title>User Management | Sporty</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary-blue: #2563eb;
                --light-blue: #3b82f6;
                --lighter-blue: #93c5fd;
                --dark-blue: #1e40af;
                --white: #ffffff;
                --light-gray: #f3f4f6;
                --medium-gray: #e5e7eb;
                --dark-gray: #6b7280;
                --darker-gray: #374151;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Roboto', sans-serif;
            }

            .admin-navbar {
                background-color: #2c3e50;
                padding: 24px 0;
                margin-bottom: 20px;
                width: 100%;
                position: sticky;
                top: 0;
                z-index: 1000;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }

            .nav-links {
                display: flex;
                gap: 15px;
                justify-content: center;
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 20px;
            }

            .nav-links a {
                color: white;
                text-decoration: none;
                padding: 8px 16px;
                border-radius: 4px;
                transition: all 0.3s ease;
            }

            .nav-links a:hover {
                background-color: #34495e;
            }

            .nav-links a.active {
                background-color: #3498db;
                font-weight: bold;
            }
            body {
                background-color: #f8fafc;
                color: var(--darker-gray);
            }

            .container {
                max-width: 1200px;
                margin: 0 auto;
                padding: 20px;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 15px;
                border-bottom: 1px solid var(--medium-gray);
            }

            .page-title {
                font-size: 28px;
                font-weight: 600;
                color: var(--dark-blue);
            }

            .search-bar {
                display: flex;
                align-items: center;
                background: var(--white);
                border-radius: 8px;
                padding: 8px 15px;
                box-shadow: 0 2px 4px rgba(0,0,0,0.05);
                width: 350px;
                border: 1px solid var(--medium-gray);
                transition: all 0.3s ease;
            }

            .search-bar:focus-within {
                border-color: var(--primary-blue);
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            }

            .search-bar input {
                flex: 1;
                border: none;
                outline: none;
                padding: 8px;
                font-size: 14px;
                background: transparent;
            }

            .close-icon {
                color: var(--dark-gray);
                cursor: pointer;
                margin-right: 10px;
                font-size: 14px;
            }

            .search-icon-btn {
                background: none;
                border: none;
                cursor: pointer;
                color: var(--primary-blue);
                padding: 0;
            }

            .search-icon {
                font-size: 16px;
            }

            .user-table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0;
                background: var(--white);
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            }

            .user-table thead {
                background-color: var(--primary-blue);
                color: var(--white);
            }

            .user-table th {
                padding: 16px 20px;
                text-align: left;
                font-weight: 500;
                text-transform: uppercase;
                font-size: 14px;
                letter-spacing: 0.5px;
            }

            .user-table tbody tr {
                transition: all 0.2s ease;
                border-bottom: 1px solid var(--medium-gray);
            }

            .user-table tbody tr:last-child {
                border-bottom: none;
            }

            .user-table tbody tr:hover {
                background-color: var(--light-gray);
                cursor: pointer;
                transform: translateY(-1px);
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            }

            .user-table td {
                padding: 14px 20px;
                color: var(--darker-gray);
                border-bottom: 1px solid var(--medium-gray);
            }

            .role-badge {
                display: inline-block;
                padding: 4px 10px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 500;
                text-transform: uppercase;
            }

            .role-admin {
                background-color: #fef2f2;
                color: #dc2626;
                border: 1px solid #fecaca;
            }

            .role-user {
                background-color: #ecfdf5;
                color: #059669;
                border: 1px solid #a7f3d0;
            }

            .status-badge {
                display: inline-block;
                padding: 4px 10px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 500;
                text-transform: capitalize;
            }

            .status-available {
                background-color: #f0fdf4;
                color: #16a34a;
                border: 1px solid #86efac;
            }

            .status-ban {
                background-color: #fef2f2;
                color: #dc2626;
                border: 1px solid #fecaca;
            }


            .no-users {
                text-align: center;
                padding: 40px;
                color: var(--dark-gray);
                font-size: 16px;
            }

            .table-footer {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-top: 20px;
                padding: 15px 0;
            }

            .records-count {
                color: var(--dark-gray);
                font-size: 14px;
            }
        </style>
    </head>
    <body>
        <%
            User user = (User) session.getAttribute("user");
        %>
        <div class="admin-navbar">
            <div class="nav-links">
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

        <div class="container">
            <div class="header">
                <h1 class="page-title">User Management</h1>
                <form method="GET">
                    <div class="search-bar">
                        <input type="text" placeholder="Search users..." id="search-bar" name="search" value="<%= request.getParameter("search") != null ? request.getParameter("search") : ""%>">
                        <i class="fas fa-times close-icon" id="close-icon"></i>
                        <button type="submit" class="search-icon-btn">
                            <i class="fas fa-search search-icon"></i>
                        </button>
                    </div>
                </form>
            </div>

            <table class="user-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<User> userList = (List<User>) request.getAttribute("userList");
                        if (userList != null && !userList.isEmpty()) {
                            for (User users : userList) {
                                String roleClass = "user".equalsIgnoreCase(users.getRole()) ? "role-user" : "role-admin";
                                String statusClass = "status-" + users.getStatus().toLowerCase();
                                String url = "UserDetail?id=" + users.getUserId();
                                if ("Staff".equals(user.getRole())) {
                                    url += "&mode=Profile";
                                }
                    %>
                    <tr onclick="window.location.href = '<%=url%>'">
                        <td><%= users.getUserId()%></td>
                        <td><strong><%= users.getLastName()%> <%= users.getFirstName()%></strong></td>
                        <td><%= users.getEmail()%></td>
                        <td><span class="role-badge <%= roleClass%>"><%= users.getRole()%></span></td>
                        <td><span class="status-badge <%= statusClass%>"><%= users.getStatus()%></span></td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="5" class="no-users">
                            <i class="fas fa-user-slash" style="font-size: 24px; margin-bottom: 10px;"></i>
                            <p>No users found</p>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>

            <div class="table-footer">
                <div class="records-count">
                    Showing <%= userList != null ? userList.size() : 0%> records
                </div>
            </div>
        </div>

        <script>
            // Clear search input when close icon is clicked
            document.getElementById('close-icon').addEventListener('click', function () {
                document.getElementById('search-bar').value = '';
            });
        </script>
    </body>
</html>