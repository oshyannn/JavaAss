<%@page import="java.util.ArrayList"%>
<%@page import="com.sporty.model.User"%>
<%@page import="com.sporty.model.Delivery"%>
<%@page import="com.sporty.model.Product"%>
<%@page import="com.sporty.model.Address"%>
<%@page import="com.sporty.model.Payment"%>
<%@page import="com.sporty.model.OrderDetail"%>
<%@page import="com.sporty.model.Orders"%>
<%@page import="java.util.List"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Transaction History</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            /* Header styles (exactly as provided) */
            .header {
                background-color: white;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                position: sticky;
                top: 0;
                z-index: 100;
            }
            .mov-bar-container {
                display: flex;
                justify-content: center;
            }
            .mov-bar {
                width: 85%;
                height: 15%;
                background-color: rgb(234, 192, 137);
                position: fixed;
                top: 5%;
                z-index: 999;
                border-radius: 5px;
                transition: all 0.5s;
                margin-top: -20px;
                margin-left: 0%;
            }
            .header-container {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-left: 0%;
                padding: 10px 5px;
                width: 100%;
                margin-top: -2%;
            }
            .logo {
                font-size: 28px;
                font-weight: 700;
                color: var(--primary);
                text-decoration: none;
                margin-left: 3%;
                margin-top: 1%;
                transition: left 0.3s ease;
                width:10%;
                height:15%;
            }
            .logo span {
                color: var(--secondary);
            }
            .search-bar {
                display: flex;
                align-items: center;
                background: #f6f6f6;
                padding: 5px;
                border-radius: 25px;
                width: auto;
                justify-content: space-between;
                margin: 0 20px;
                flex-grow: 1;
                margin-top: 1.5%;
            }
            .search-bar input {
                border: none;
                background: transparent;
                outline: none;
                flex: 1;
                padding: 10px;
                font-size: 16px;
            }
            .search-bar .search-icon,
            .search-bar .close-icon {
                border: none;
                cursor: pointer;
                padding: 5px;
                font-size: 18px;
            }
            .search-icon-btn {
                background: none;
                border: none;
                padding: 0;
                cursor: pointer;
            }
            .header-icons {
                display: flex;
                gap: 30px;
                margin-right: 2%;
                margin-top: 2.3%;
                transition: right 0.3s ease;
            }
            .cart-icon {
                position: relative;
            }
            .cart-badge {
                position: absolute;
                top: -5px;
                right: -5px;
                background: var(--secondary);
                width: 8px;
                height: 8px;
                border-radius: 50%;
                display: none;
                align-items: center;
                justify-content: center;
            }
            .header-icons a {
                color: var(--dark);
                text-decoration: none;
                display: flex;
                flex-direction: column;
                align-items: center;
                font-size: 12px;
                position: relative;
            }
            .header-icons i {
                font-size: 18px;
                margin-bottom: 3px;
            }
            @media (max-width: 992px) {
                .header-container {
                    flex-wrap: wrap;
                    padding: 15px;
                }
                .logo {
                    order: 1;
                }
                .mobile-menu-btn {
                    display: block;
                    order: 2;
                }
                .search-bar {
                    order: 3;
                    flex: 0 0 100%;
                    margin-top: 100px;
                }
            }

            /* Simplified transaction history styles */
            :root {
                --primary: #2c3e50;
                --secondary: #3498db;
                --light: #f8f9fa;
                --dark: #343a40;
                --success: #28a745;
                --warning: #ffc107;
                --danger: #dc3545;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f5f5f5;
                margin: 0;
                padding-top: 150px; /* Adjusted to account for fixed header */
            }


            /* Container adjustments */
            .container {
                max-width: 1200px;
                margin: 0 auto; /* Changed from 20px to 0 to remove extra top margin */
                padding: 0 15px;
                position: relative;
                z-index: 1; /* Ensure content appears below header */
            }


            .tabs {
                display: flex;
                background: var(--primary);
                margin-bottom: 20px;
                border-radius: 8px;
                overflow: hidden;
                position: sticky;
                margin-top: 120px; /* Position below header */
                z-index: 10; /* Ensure tabs stay above content */
            }

            .tabs a {
                color: white;
                padding: 12px 20px;
                text-decoration: none;
                font-weight: 500;
            }

            .tabs a.active {
                background: rgba(255,255,255,0.1);
                border-bottom: 2px solid var(--secondary);
            }

            .tab-content {
                display: none;
            }

            .tab-content.active {
                display: block;
            }

            .order-card {
                background: white;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-bottom: 20px;
                overflow: hidden;
            }

            .order-header {
                padding: 15px;
                background: var(--light);
                border-bottom: 1px solid #eee;
            }

            .order-header h3 {
                margin: 0;
                color: var(--primary);
            }

            .order-header p {
                margin: 5px 0 0;
                color: #666;
                font-size: 14px;
            }

            .order-table {
                width: 100%;
                border-collapse: collapse;
            }

            .order-table th {
                padding: 12px 15px;
                text-align: left;
                background: var(--light);
            }

            .order-table td {
                padding: 12px 15px;
                border-bottom: 1px solid #eee;
            }

            .order-summary {
                padding: 15px;
                text-align: right;
                background: var(--light);
            }

            .status {
                display: inline-block;
                padding: 3px 8px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: 600;
            }

            .status.shipping {
                background: #fff3cd;
                color: #856404;
            }

            .status.delivered {
                background: #d4edda;
                color: #155724;
            }

            .status.cancelled {
                background: #f8d7da;
                color: #721c24;
            }

            .no-orders {
                text-align: center;
                padding: 40px;
                color: #666;
            }

            .tab-button {
                flex: 1;
                padding: 12px 20px;
                border: none;
                background: transparent;
                color: white;
                font-family: inherit;
                font-size: 16px;
                font-weight: 500;
                cursor: pointer;
                transition: all 0.3s ease;
                text-align: center;
            }

            .tab-button:hover {
                background: rgba(255,255,255,0.1);
            }

            .tab-button.active {
                background: rgba(255,255,255,0.15);
                border-bottom: 3px solid var(--secondary);
            }

            .order-table {
                width: 100%;
                border-collapse: collapse;
                table-layout: fixed; /* This makes columns respect the width */
            }

            .order-table th,
            .order-table td {
                padding: 12px 15px;
                border-bottom: 1px solid #eee;
                word-wrap: break-word; /* Ensures long text wraps */
            }

            .order-table th:nth-child(1),
            .order-table td:nth-child(1) {
                width: 60%; /* Product column takes 60% width */
            }

            .order-table th:nth-child(2),
            .order-table td:nth-child(2) {
                width: 15%; /* Quantity column takes 15% width */
                text-align: center;
            }

            .order-table th:nth-child(3),
            .order-table td:nth-child(3) {
                width: 25%; /* Price column takes 25% width */
                text-align: right;
            }
        </style>
    </head>
    <body>
        <header class="header">
            <div class="mov-bar-container">
                <div class="mov-bar">
                    <div class="header-container">
                        <a href="Home.jsp" class="logo">
                            <img src="Image/OKLOGOO.png" style="width:100%;" alt="OKNOTPROBLEM">
                        </a>
                        <form method="GET" action="Product" class="search-bar">
                            <button type="submit" class="search-icon-btn">
                                <i class="fas fa-search search-icon"></i>
                            </button>
                            <input type="text" placeholder="Search for products..." id="search-bar" name="search">
                            <i class="fas fa-times close-icon" id="close-icon"></i>
                        </form>

                        <div class="header-icons">
                            <a href="Cart" class="cart-icon">
                                <i class="fas fa-shopping-cart"></i>
                                <span>Cart</span>
                                <span class="cart-badge"></span>
                            </a>
                            <a href="About.jsp">
                                <i class="fas fa-question-circle"></i>
                                <span>About</span>
                            </a>
                            <a href="UserProfile.jsp" class="cart-icon">
                                <i class="fas fa-user"></i>
                                <span>Account</span>
                                <span class="cart-badge"></span>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <div class="container" style="margin-top:3%; margin-bottom: 3%;">
            <div class="tabs">
                <button type="button" onclick="showTab(1)" class="tab-button active">Shipping Orders</button>
                <button type="button" onclick="showTab(2)" class="tab-button">Completed Orders</button>
            </div>

            <!-- Tab 1 Content - Shipping Orders -->
            <div id="tab1" class="tab-content active">

                <%
                    try {
                        User user = (User) session.getAttribute("user");
                        List<Object[]> total = (List<Object[]>) request.getAttribute("TotalOrder");
                        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(Locale.US);

                        if (total != null && !total.isEmpty()) {
                            String prevOrderId = "";
                            Orders currentOrder = null;

                            for (Object[] o : total) {
                                Orders order = (Orders) o[0];
                                OrderDetail detail = (OrderDetail) o[1];
                                Product product = (Product) o[2];
                                Delivery delivery = (Delivery) o[3];
                                Address address = (Address) o[4];
                                Payment payment = (Payment) o[5];
                                String currentOrderId = order.getOrderId();

                                if (!currentOrderId.equals(prevOrderId)) {
                                    if (currentOrder != null) {
                %>
                </tbody>
                </table>
                <div class="order-summary" style="color: black;">
                    <strong>Total Amount: </strong>
                    RM <%= currencyFormat.format(currentOrder.getTotalAmount()).replace("$", "")%>
                </div>
            </div>
            <%
                }

                prevOrderId = currentOrderId;
                currentOrder = order;
            %>
            <a href="trackOrder?id=<%=order.getOrderId()%>" style="text-decoration: none;">
                <div class="order-card">
                    <div class="order-header">

                        <h3>Order #<%= order.getOrderId()%></h3>

                        <p>
                            Ordered on <%= order.getOrderDate().toLocalDate()%> | 
                            Status: 
                            <span class="status 
                                  <% if (delivery.getDeliveryStatus().toLowerCase().contains("shipped")) { %>
                                  shipping
                                  <% } else if (delivery.getDeliveryStatus().toLowerCase().contains("delivered")) { %>
                                  delivered
                                  <% } else if (delivery.getDeliveryStatus().toLowerCase().contains("cancelled")) { %>
                                  cancelled
                                  <% }%>">
                                <%= delivery.getDeliveryStatus()%>
                            </span>
                            <br/>
                            *includes tax 6%
                        </p>
                    </div>
                    <table class="order-table" style="color:black;">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Quantity</th>
                                <th>Unit Price</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                }
                            %>
                            <tr>
                                <td><%= product.getProductName()%></td>
                                <td><%= detail.getQuantity()%></td>
                                <td>RM <%= currencyFormat.format(product.getUnitPrice()).replace("$", "")%></td>
                            </tr>
                            <%
                                }

                                if (currentOrder != null) {
                            %>
                        </tbody>
                    </table>
                    <div class="order-summary" style="color:black;">
                        <strong>Total Amount: </strong>
                        RM <%= currencyFormat.format(currentOrder.getTotalAmount()).replace("$", "")%>
                    </div>
                </div>
            </a>
            <%
                }
            } else {
            %>
            <div class="no-orders">
                <p>No shipping orders found.</p>
            </div>
            <%
                }
            } catch (Exception e) {
            %>
            <div class="no-orders">
                <p>An error occurred while loading orders.</p>
            </div>
            <%
                    e.printStackTrace();
                }
            %>
        </div>

        <!-- Tab 2 Content - Complete Orders -->
        <div id="tab2" class="tab-content">
            <%
                try {
                    User user = (User) session.getAttribute("user");
                    List<Object[]> total1 = (List<Object[]>) request.getAttribute("CompleteOrder");
                    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(Locale.US);

                    if (total1 != null && !total1.isEmpty()) {
                        String prevOrderId = "";
                        Orders currentOrder = null;

                        for (Object[] o : total1) {
                            Orders order = (Orders) o[0];
                            OrderDetail detail = (OrderDetail) o[1];
                            Product product = (Product) o[2];
                            Delivery delivery = (Delivery) o[3];
                            Address address = (Address) o[4];
                            Payment payment = (Payment) o[5];
                            String currentOrderId = order.getOrderId();

                            if (!currentOrderId.equals(prevOrderId)) {
                                if (currentOrder != null) {
            %>
        </tbody>
    </table>
    <div class="order-summary" style="color: black;">
        <strong>Total Amount: </strong>
        RM <%= currencyFormat.format(currentOrder.getTotalAmount()).replace("$", "")%>
    </div>
</div>
<%
    }

    prevOrderId = currentOrderId;
    currentOrder = order;
%>
<a href="Rating?id=<%=order.getOrderId()%>" style="text-decoration: none;">
    <div class="order-card">
        <div class="order-header">
            <h3>Order #<%= order.getOrderId()%></h3>
            <p>
                Ordered on <%= order.getOrderDate().toLocalDate()%> | 
                Status: <span class="status delivered"><%= delivery.getDeliveryStatus()%></span>
                <br/>*includes tax 6%
            </p>
        </div>
        <table class="order-table" style="color:black;">
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Quantity</th>
                    <th>Unit Price</th>
                </tr>
            </thead>
            <tbody>
                <%
                    }
                %>
                <tr>
                    <td><%= product.getProductName()%></td>
                    <td><%= detail.getQuantity()%></td>
                    <td>RM <%= currencyFormat.format(product.getUnitPrice()).replace("$", "")%></td>
                </tr>
                <%
                    }

                    if (currentOrder != null) {
                %>
            </tbody>
        </table>
        <div class="order-summary" style="color:black;">
            <strong>Total Amount: </strong>
            RM <%= currencyFormat.format(currentOrder.getTotalAmount()).replace("$", "")%>
        </div>
    </div>
</a>
<%
    }
} else {
%>
<div class="no-orders">
    <p>No completed orders found.</p>
</div>
<%
    }
} catch (Exception e) {
%>
<div class="no-orders">
    <p>An error occurred while loading completed orders.</p>
</div>
<%
        e.printStackTrace();
    }
%>
</div>
</div>

<script>
    window.addEventListener("scroll", function () {
        let movBar = document.querySelector(".mov-bar");
        let logo = document.querySelector(".logo");
        const originalMovBarWidth = "85%";
        const originalMovBarTop = "5%";
        const originalMovBarRadius = "5px";
        const originalLogoWidth = "10%";
        const originalLogoHeight = "15%";

        if (window.scrollY > 50) {
            movBar.style.width = "100%";
            movBar.style.top = "0";
            movBar.style.borderRadius = "0";
            logo.style.width = "10%";
            logo.style.height = "15%";
            logo.style.marginTop = "1.4%";
        } else {
            movBar.style.width = originalMovBarWidth;
            movBar.style.top = originalMovBarTop;
            movBar.style.borderRadius = originalMovBarRadius;
            logo.style.width = originalLogoWidth;
            logo.style.height = originalLogoHeight;
            logo.style.margintop = "-1%";
        }
    });

    function showTab(tabNumber) {
        // Update tabs active state
        const tabLinks = document.querySelectorAll('.tabs a');
        tabLinks.forEach(link => link.classList.remove('active'));
        tabLinks[tabNumber - 1].classList.add('active');

        // Show selected tab
        const tabs = document.querySelectorAll('.tab-content');
        tabs.forEach(tab => tab.classList.remove('active'));
        document.getElementById('tab' + tabNumber).classList.add('active');
    }

    document.addEventListener('DOMContentLoaded', function () {
        showTab(1);
    });

    function showTab(tabNumber) {
        // Update button active state
        const tabButtons = document.querySelectorAll('.tab-button');
        tabButtons.forEach(button => button.classList.remove('active'));
        tabButtons[tabNumber - 1].classList.add('active');

        // Show selected tab
        const tabs = document.querySelectorAll('.tab-content');
        tabs.forEach(tab => tab.classList.remove('active'));
        document.getElementById('tab' + tabNumber).classList.add('active');
    }

    document.addEventListener('DOMContentLoaded', function () {
        showTab(1);
    });

    // Update scroll handler to account for new layout
    window.addEventListener("scroll", function () {
        let movBar = document.querySelector(".mov-bar");
        let logo = document.querySelector(".logo");

        if (window.scrollY > 50) {
            movBar.style.width = "100%";
            movBar.style.top = "0";
            movBar.style.borderRadius = "0";
            document.body.style.paddingTop = "100px"; // Adjust when scrolled
        } else {
            movBar.style.width = "85%";
            movBar.style.top = "5%";
            movBar.style.borderRadius = "5px";
            document.body.style.paddingTop = "120px"; // Reset to original
        }
    });

    // Tab switching function remains the same
    function showTab(tabNumber) {
        const tabButtons = document.querySelectorAll('.tab-button');
        tabButtons.forEach(button => button.classList.remove('active'));
        tabButtons[tabNumber - 1].classList.add('active');

        const tabs = document.querySelectorAll('.tab-content');
        tabs.forEach(tab => tab.classList.remove('active'));
        document.getElementById('tab' + tabNumber).classList.add('active');
    }

    document.addEventListener('DOMContentLoaded', function () {
        showTab(1);
    });
</script>
</body>
</html>