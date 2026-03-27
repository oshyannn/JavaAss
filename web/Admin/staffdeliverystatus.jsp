<%@page import="com.sporty.model.User"%>
<%@page import="com.sporty.model.Delivery"%>
<%@page import="com.sporty.model.Orders"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Order Management</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary-blue: #3498db;
                --primary-dark: #2980b9;
                --accent-color: #f39c12;
                --light-bg: #f5f9fc;
                --dark-text: #2c3e50;
                --success: #2ecc71;
                --warning: #f1c40f;
                --danger: #e74c3c;
                --light-gray: #ecf0f1;
                --white: #ffffff;
                --shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            }

            body {
                background-color: var(--light-bg);
                font-family: 'Poppins', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                color: var(--dark-text);
                padding-bottom: 2rem;
            }

            .container-wrapper {
                max-width: 1400px;
                margin: 2rem auto;
                padding: 0 20px;
            }

            .management-header {
                display: flex;
                align-items: center;
                background: linear-gradient(135deg, var(--primary-blue), var(--primary-dark));
                color: var(--white);
                padding: 1.5rem 2rem;
                border-radius: 12px 12px 0 0;
                margin-bottom: 0;
                position: relative;
                overflow: hidden;
                box-shadow: var(--shadow);
            }

            .management-header::before {
                content: "";
                position: absolute;
                top: 0;
                right: 0;
                width: 300px;
                height: 100%;
                background: rgba(255, 255, 255, 0.1);
                transform: skewX(-30deg);
            }

            .management-header i {
                background: var(--white);
                color: var(--primary-blue);
                padding: 0.7rem;
                border-radius: 50%;
                margin-right: 1rem;
                box-shadow: 0 3px 10px rgba(0, 0, 0, 0.2);
            }

            .search-bar {
                display: flex;
                align-items: center;
                background-color: var(--white);
                padding: 1.2rem 2rem;
                border-bottom: 1px solid var(--light-gray);
                position: relative;
            }

            .search-bar input {
                flex: 1;
                border: 2px solid var(--light-gray);
                border-radius: 50px;
                padding: 0.7rem 1.2rem 0.7rem 3rem;
                font-size: 1rem;
                transition: all 0.3s;
                outline: none;
            }

            .search-bar input:focus {
                border-color: var(--primary-blue);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.25);
            }

            .search-icon-btn {
                position: absolute;
                left: 3rem;
                background: none;
                border: none;
                color: var(--primary-blue);
                font-size: 1.1rem;
                cursor: pointer;
                padding: 0;
                z-index: 2;
            }

            .close-icon {
                position: absolute;
                right: 3.5rem;
                color: var(--dark-text);
                font-size: 1rem;
                cursor: pointer;
                opacity: 0.6;
                transition: all 0.2s;
            }

            .close-icon:hover {
                opacity: 1;
                color: var(--danger);
            }

            .custom-table {
                background: var(--white);
                border-radius: 12px;
                overflow: hidden;
                box-shadow: var(--shadow);
            }

            .table-header {
                background: linear-gradient(135deg, #34495e, #2c3e50);
                color: var(--white);
                font-weight: 500;
                text-transform: uppercase;
                font-size: 0.85rem;
                letter-spacing: 0.5px;
            }

            .table-header th {
                padding: 1.2rem 1rem;
                border: none;
            }

            .table-header i {
                background: rgba(255, 255, 255, 0.2);
                padding: 0.5rem;
                border-radius: 50%;
                margin-right: 0.5rem;
                font-size: 0.8rem;
                width: 25px;
                height: 25px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
            }

            .table tbody tr {
                transition: all 0.3s ease;
                border-bottom: 1px solid var(--light-gray);
            }

            .table tbody tr:last-child {
                border-bottom: none;
            }

            .table-hover tbody tr:hover {
                background-color: rgba(52, 152, 219, 0.08);
                transform: translateY(-2px);
                box-shadow: 0 5px 10px rgba(0, 0, 0, 0.05);
            }

            .product-image-cell {
                padding: 1rem;
            }

            .product-image-cell img {
                border-radius: 8px;
                border: 1px solid var(--light-gray);
                transition: all 0.3s;
                object-fit: cover;
                box-shadow: 0 3px 8px rgba(0, 0, 0, 0.1);
            }

            .product-image-cell img:hover {
                transform: scale(1.05);
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
            }

            .status-badge {
                padding: 0.6em 1em;
                border-radius: 50px;
                font-size: 0.85em;
                font-weight: 600;
                letter-spacing: 0.5px;
                display: inline-flex;
                align-items: center;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                transition: all 0.3s;
            }

            .status-badge:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
            }

            .status-badge i {
                margin-right: 5px;
                font-size: 0.9em;
            }

            .form-select {
                padding: 0.6rem 2rem 0.6rem 1rem;
                border-radius: 50px;
                font-size: 0.9rem;
                border: 2px solid var(--light-gray);
                background-position: right 1rem center;
                cursor: pointer;
                transition: all 0.3s;
            }

            .form-select:focus {
                border-color: var(--primary-blue);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.25);
            }

            td {
                padding: 1rem;
                vertical-align: middle;
            }

            .btn-action {
                padding: 0.5rem 1rem;
                border-radius: 50px;
                font-size: 0.85rem;
                font-weight: 500;
                transition: all 0.3s;
            }

            .eta-badge {
                background: var(--light-gray);
                color: var(--dark-text);
                padding: 0.5rem 1rem;
                border-radius: 50px;
                display: inline-flex;
                align-items: center;
                font-size: 0.85rem;
                font-weight: 500;
            }

            .eta-badge i {
                color: var(--accent-color);
                margin-right: 5px;
            }

            /* Custom Select Styling */
            .custom-select-wrapper {
                position: relative;
                display: inline-block;
                width: 100%;
            }

            .select-icon {
                position: absolute;
                right: 12px;
                top: 50%;
                transform: translateY(-50%);
                pointer-events: none;
                color: var(--primary-blue);
            }

            /* Status Specific Colors */
            .bg-shipping {
                background-color: #f1c40f;
                color: #000;
            }

            .bg-delivered {
                background-color: #3498db;
                color: #fff;
            }

            .bg-completed {
                background-color: #2ecc71;
                color: #fff;
            }

            /* Empty State */
            .empty-state {
                text-align: center;
                padding: 3rem;
                color: #7f8c8d;
            }

            .empty-state i {
                font-size: 4rem;
                margin-bottom: 1rem;
                opacity: 0.3;
            }

            .custom-table .table {
                table-layout: fixed;
                width: 100%;
            }

            .table-header th {
                padding: 1.2rem 1rem !important;
                vertical-align: middle;
            }

            .table td {
                padding: 1rem !important;
                vertical-align: middle;
            }

            /* Specific column width adjustments */
            .table-header th:nth-child(1),
            .table td:nth-child(1) {  /* Product Image column */
                width: 120px;
            }

            .table-header th:nth-child(7),
            .table td:nth-child(7) {  /* Actions column */
                width: 200px;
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
        <div class="container-wrapper">
            <h2 class="management-header">
                <i class="fas fa-clipboard-list"></i>Order Management
            </h2>

            <div class="custom-table">
                <form method="GET" action="searchtracknumber" class="search-bar">
                    <button type="submit" class="search-icon-btn">
                        <i class="fas fa-search"></i>
                    </button>
                    <input type="text" placeholder="Search by tracking number..." id="search-bar" name="trackingNumber">
                    <i class="fas fa-times close-icon" id="close-icon"></i>
                </form>

                <table class="table table-hover table-borderless mb-0">
                    <thead class="table-header">
                        <tr>
                            <th><i class="fas fa-tag"></i> OID</th>
                            <th><i class="fas fa-cubes"></i> UID</th>
                            <th><i class="fas fa-coins"></i> Order Date</th>
                            <th><i class="fas fa-truck"></i> PID</th>
                            <th><i class="fas fa-calendar-day"></i>Status</th>
                            <th><i class="fas fa-calendar-day"></i> ETA</th>
                            <th class="pe-4"><i class="fas fa-cog"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody class="border-top-0">
                        <% List<Object[]> Orders = (List<Object[]>) request.getAttribute("OrderId"); %>
                        <% if (Orders != null) {
                                for (Object[] o : Orders) {
                                    Orders order = (Orders) o[0];
                                    Delivery delivery = (Delivery) o[1];

                        %>
                        <tr class="align-middle">
                            <td><%= order.getOrderId()%></td>
                            <td><%= order.getUser_Id()%></td>
                            <td><%= order.getOrderDate()%></td>
                            <td><%= order.getPaymentId()%></td>
                            <td>
                                <span class="status-badge 
                                      <%= delivery.getDeliveryStatus().equals("Completed") ? "bg-completed"
                                              : delivery.getDeliveryStatus().equals("Delivered") ? "bg-delivered"
                                              : delivery.getDeliveryStatus().equals("Shipping") ? "bg-shipping" : "bg-secondary text-white"%>">
                                    <i class="fas 
                                       <%= delivery.getDeliveryStatus().equals("Completed") ? "fa-check-circle"
                                               : delivery.getDeliveryStatus().equals("Delivered") ? "fa-truck"
                                               : delivery.getDeliveryStatus().equals("Shipping") ? "fa-shipping-fast" : "fa-question"%> 
                                       me-2"></i>
                                    <%= delivery.getDeliveryStatus()%>
                                </span>
                            </td>
                            <td>
                                <% if (delivery.getEstimatedArrival() != null) {%>
                                <span class="eta-badge">
                                    <i class="fas fa-clock"></i>
                                    <%= delivery.getEstimatedArrival()%>
                                </span>
                                <% } else { %>
                                <span class="text-muted">N/A</span>
                                <% }%>
                            </td>
                            <td class="pe-4">
                                <form action="updatestaffdeliverystatus" method="get">
                                    <input type="hidden" name="orderId" value="<%= order.getOrderId()%>">
                                    <div class="custom-select-wrapper">
                                        <select name="newStatus" class="form-select" onchange="this.form.submit()">
                                            <option value="Shipping" <%= delivery.getDeliveryStatus().equals("Shipping") ? "selected" : ""%>>
                                                🚚 Shipping
                                            </option>
                                            <option value="Delivered" <%= delivery.getDeliveryStatus().equals("Delivered") ? "selected" : ""%>>
                                                📦 Delivered
                                            </option>
                                            <option value="Completed" <%= delivery.getDeliveryStatus().equals("Completed") ? "selected" : ""%>>
                                                ✅ Completed
                                            </option>
                                        </select>
                                        <i class="fas fa-chevron-down select-icon"></i>
                                    </div>
                                </form>
                            </td>
                        </tr>
                        <% }
                        } else { %>
                        <tr>
                            <td colspan="7" class="empty-state">
                                <i class="fas fa-box-open"></i>
                                <p>No orders found. New orders will appear here when they are placed.</p>
                            </td>
                        </tr>
                        <% }%>
                    </tbody>
                </table>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                            // Clear search field
                                            document.getElementById('close-icon').addEventListener('click', function () {
                                                document.getElementById('search-bar').value = '';
                                                document.getElementById('search-bar').focus();
                                            });

                                            // Add animation to status badges
                                            document.addEventListener('DOMContentLoaded', function () {
                                                const badges = document.querySelectorAll('.status-badge');
                                                badges.forEach(badge => {
                                                    badge.addEventListener('mouseenter', function () {
                                                        const icon = this.querySelector('i');
                                                        icon.classList.add('fa-beat');
                                                        setTimeout(() => {
                                                            icon.classList.remove('fa-beat');
                                                        }, 1000);
                                                    });
                                                });
                                            });

        </script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Get the current URL parameters
                const urlParams = new URLSearchParams(window.location.search);

                // Check if trackingNumber parameter exists and is empty
                if (urlParams.has('trackingNumber') && urlParams.get('trackingNumber') === '') {
                    // Remove all parameters but keep the ?
                    const newUrl = window.location.pathname + '?';

                    // Reload the page with clean URL
                    window.location.href = newUrl;
                }
            });
        </script>
    </body>
</html>