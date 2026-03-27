<%@page import="com.sporty.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.sporty.model.Product"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap"
              rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <title>OKNOPROBLEM - Product List</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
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

            /* Rest of your existing styles */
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
                color:inherit;
            }

            .search-icon-btn {
                background: #f6f6f6 !important;
                border: none;
                padding: 0;
                cursor: pointer;
            }

            .search-icon-btn .fa-search {
                color: #000 !important;
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                padding: 0;
                background-color: #f4f7fb;
                color: #333;
            }

            .container-grid {
                display: grid;
                grid-template-columns: 15% 85%;
                gap: 20px;
                padding: 20px;
            }

            .filterList {
                background-color: #ffffff;
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            }

            .filterList h4 {
                margin-top: 0;
                color: #007bff;
            }

            .filterList label {
                display: block;
                margin-bottom: 10px;
                font-weight: 500;
            }

            .filterList input[type="checkbox"] {
                margin-right: 8px;
            }

            #clearFiltersBtn {
                margin-bottom: 15px;
                background-color: #007bff;
                color: white;
                border: none;
                padding: 6px 12px;
                border-radius: 6px;
                cursor: pointer;
            }

            /* Product List Table Styles */
            .product-list-container {
                background-color: white;
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                overflow-x: auto;
            }

            .product-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            .product-table th {
                background-color: #f8f9fa;
                padding: 12px 15px;
                text-align: left;
                font-weight: 600;
                color: #495057;
                border-bottom: 2px solid #dee2e6;
            }

            .product-table td {
                padding: 12px 15px;
                border-bottom: 1px solid #dee2e6;
                vertical-align: middle;
            }

            .product-table tr:hover {
                background-color: #f8f9fa;
            }

            .product-id {
                font-weight: 500;
                color: #2c3e50;
            }

            .product-name {
                font-weight: 500;
                color: #2c3e50;
            }

            .product-stock {
                font-weight: 500;
                color: #2c3e50;
                text-align: center;
            }

            .product-status {
                font-weight: 500;
                padding: 6px 12px;
                border-radius: 20px;
                font-size: 14px;
                text-align: center;
                display: inline-block;
            }

            .status-active {
                background-color: #d4edda;
                color: #155724;
            }

            .status-inactive {
                background-color: #f8d7da;
                color: #721c24;
            }

            .no-products {
                text-align: center;
                padding: 50px 0;
                grid-column: 1 / -1;
            }

            .pagination {
                text-align: center;
                margin-top: 30px;
                margin-bottom: 50px;
            }

            .pagination a,
            .pagination span {
                margin: 0 5px;
                padding: 8px 14px;
                text-decoration: none;
                border: 1px solid #007bff;
                border-radius: 6px;
                color: #007bff;
                transition: background-color 0.3s;
            }

            .pagination a:hover {
                background-color: #e6f0ff;
            }

            .pagination .current {
                background-color: #007bff;
                color: white;
                font-weight: bold;
            }

            form#searchForm {
                padding: 20px;
                background-color: #ffffff;
                margin: 10px 20px 20px;
                border-radius: 12px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            }

            #searchInput {
                padding: 8px 12px;
                border-radius: 6px;
                border: 1px solid #ccc;
                width: 250px;
                margin-right: 10px;
            }

            button[type="submit"] {
                background-color: #007bff;
                border: none;
                color: white;
                padding: 8px 14px;
                border-radius: 6px;
                cursor: pointer;
            }

            @media (max-width: 768px) {
                .container-grid {
                    grid-template-columns: 1fr;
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
    </head>
    <body>
        <%
            int currentPage = 1;
            String pageParam = request.getParameter("page");
            if (pageParam != null) {
                try {
                    currentPage = Integer.parseInt(pageParam);
                } catch (NumberFormatException e) {
                    currentPage = 1;
                }
            }
            int totalPages = (int) request.getAttribute("totalPage");
            int startPage = Math.max(1, currentPage - 2);
            int endPage = Math.min(totalPages, currentPage + 2);
            String[] filters = request.getParameterValues("filter");
            List<String> catList = (List<String>) request.getAttribute("catList");
            List<Product> productList = (List<Product>) request.getAttribute("ProductList");
        %>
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

        <form id="searchForm" method="GET" class="search-bar">
            <button type="submit" class="search-icon-btn">
                <i class="fas fa-search search-icon"></i>
            </button>
            <input type="text" placeholder="Search for products by name..." id="searchInput" name="search" value="<%= request.getParameter("search") != null ? request.getParameter("search") : ""%>" >
            <i class="fas fa-times close-icon" id="close-icon"></i>
        </form>

        <div class="container-grid">
            <div class="filterList">
                <h4>Filter</h4><br>

                <h3>All Category</h3>
                <%if (catList != null) {
                        for (String category : catList) {%>
                <label>
                    <input type="checkbox" class="filter-checkbox" value="<%=category%>"
                           <%= (filters != null && java.util.Arrays.asList(filters).contains(category)) ? "checked" : ""%> >
                    <%=category%>
                </label>
                <%}
                } else {%>
                <label>
                    No Category
                </label>
                <%}%>
                <br>

                <button type="button" id="clearFiltersBtn">Clear Filters</button><br>
            </div>

            <div class="product-list-container">
                <% if (productList != null && !productList.isEmpty()) { %>
                <table class="product-table">
                    <thead>
                        <tr>
                            <th>Product ID</th>
                            <th>Product Name</th>
                            <th>Stock Quantity</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Product p : productList) {%>
                        <tr onclick="window.location = 'EditProduct?id=<%=p.getProductId()%>';" style="cursor:pointer;">
                            <td class="product-id"><%= p.getProductId()%></td>
                            <td class="product-name"><%= p.getProductName()%></td>
                            <td class="product-stock"><%= p.getStockQuantity()%></td>
                            <td>
                                <span class="product-status <%= p.getStatus().equalsIgnoreCase("Available") ? "status-active" : "status-inactive"%>">
                                    <%= p.getStatus()%>
                                </span>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="no-products">
                    <h1>No products Found</h1>
                </div>
                <% } %>
            </div>
        </div>

        <%
            String searchParam = request.getParameter("search");
            String[] filtersArr = request.getParameterValues("filter");
            StringBuilder filterParams = new StringBuilder();
            if (filtersArr != null) {
                for (String f : filtersArr) {
                    filterParams.append("&filter=").append(f);
                }
            }
            String searchQuery = (searchParam != null && !searchParam.isEmpty()) ? "&search=" + searchParam : "";
        %>

        <div class="pagination">
            <% if (currentPage > 1) {%>
            <a href="?page=<%= currentPage - 1%><%= filterParams.toString()%><%= searchQuery%>">&laquo;</a>
            <% } %>

            <% for (int i = startPage; i <= endPage; i++) { %>
            <% if (i == currentPage) {%>
            <span class="current"><%= i%></span>
            <% } else {%>
            <a href="?page=<%= i%><%= filterParams.toString()%><%= searchQuery%>"><%= i%></a>
            <% } %>
            <% } %>

            <% if (currentPage < totalPages) {%>
            <a href="?page=<%= currentPage + 1%><%= filterParams.toString()%><%= searchQuery%>">&raquo;</a>
            <% }%>
        </div>

        <script>
            function updateURLParameter(param, value, isMulti = false) {
                const url = new URL(window.location.href);
                const params = url.searchParams;

                if (isMulti) {
                    let current = params.getAll(param);
                    if (current.includes(value)) {
                        // Remove if already exists
                        params.delete(param);
                        current = current.filter(v => v !== value);
                        current.forEach(v => params.append(param, v));
                    } else {
                        // Add it
                        params.append(param, value);
                    }
                } else {
                    if (value) {
                        params.set(param, value);
                    } else {
                        params.delete(param);
                    }
                }

                // 👇 Add this: Always reset page=1 when updating filter
                params.set("page", "1");

                window.location.href = url.pathname + "?" + params.toString();
            }

            // When filter checkbox changed
            document.querySelectorAll(".filter-checkbox").forEach(cb => {
                cb.addEventListener("change", function () {
                    updateURLParameter("filter", this.value, true);
                });
            });

            // Search form submit
            document.getElementById("searchForm").addEventListener("submit", function (e) {
                e.preventDefault();
                const searchValue = document.getElementById("searchInput").value;

                const url = new URL(window.location.href);
                const params = url.searchParams;

                if (searchValue) {
                    params.set("search", searchValue);
                } else {
                    params.delete("search");
                }

                params.set("page", "1"); // 👈 Always reset page when searching
                window.location.href = url.pathname + "?" + params.toString();
            });

            // Clear filters
            document.getElementById("clearFiltersBtn").addEventListener("click", function () {
                const url = new URL(window.location.href);
                const params = url.searchParams;

                params.delete("filter"); // Remove all filters
                params.set("page", "1"); // 👈 Reset page to 1 when clearing

                document.querySelectorAll(".filter-checkbox").forEach(cb => {
                    cb.checked = false;
                });

                window.location.href = url.pathname + "?" + params.toString();
            });

            // Clear search input
            document.getElementById("close-icon").addEventListener("click", function () {
                document.getElementById("searchInput").value = "";
            });


        </script>

    </body>
</html>