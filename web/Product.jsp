<%-- 
    Document   : product
    Created on : Apr 12, 2025, 3:11:10 PM
    Author     : LENOVO IDEAPAD
--%>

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
        <title>OKNOPROBLEM - Your Sports Equipment Destination</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            .header {
                background-color: white;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                position: sticky;
                top: 0;
                z-index: 100;
            }

            /* moving bar */
            .mov-bar-container{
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

            /* Updated Header Icons */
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
                display: none; /* Hidden by default */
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
            /* Navigation */
            .main-nav {
                background-color: var(--primary);
                border-radius: 0px 0px 5px 5px;
                height:22.5%;

            }

            .nav-container {
                margin: 0 auto;
                padding: 0 20px;
                width: 80%;
                margin-top: -1%;
                display: flex;
                justify-content: center;
            }

            .nav-menu {
                display: flex;
                list-style: none;
                padding: 0;
                /* Ensure no default padding for list */
                margin: 0;
                /* Ensure no default margin */
                gap: 30px;
            }

            .nav-menu li {
                position: relative;
            }

            .nav-menu li a {
                color: white;
                text-decoration: none;
                padding: 3px 20px;
                display: block;
                font-weight: 500;
                transition: background 0.3s;
            }

            .nav-menu li a:hover {
                background-color: rgba(255, 255, 255, 0.1);
            }

            /* Navbar styling */
            .navbar {
                z-index: 1000;
                position: relative;
                display: flex;
                justify-content: center;
            }

            /* Navigation content */
            .navContent {
                transition: 0.5s;
                background-color: white;
                height: 80px;
                position: fixed;
                width: 90%;
                display: flex;
                align-items: center;
                justify-content: space-between;
                margin: 2%;
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.3);
                padding: 0 20px;
            }

            /* Link styling inside navContent */
            .nav-link {
                display: flex;
                padding-right: 80px;
            }

            .nav-link a {
                margin-left: 30px;
                text-decoration: none;
                font-size: 100%;
                color: black;
                transition: 0.5s color;
            }

            .nav-link a:hover {
                color: rgb(67, 181, 252);
            }

            /* Mobile Menu */
            .mobile-menu-btn {
                display: none;
                background: none;
                border: none;
                color: var(--dark);
                font-size: 24px;
                cursor: pointer;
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



                .nav-menu {
                    display: none;
                    flex-direction: column;
                    width: 100%;
                    position: absolute;
                    top: 100%;
                    left: 0;
                    background-color: var(--primary);
                    z-index: 99;
                }

                .nav-menu.active {
                    display: flex;
                }

                .hero {
                    height: 400px;
                }

                .hero h1 {
                    font-size: 36px;
                }

                .hero p {
                    font-size: 18px;
                }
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
                margin-top: 10%;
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

            .product-grid {
                display: grid;
                grid-template-columns: repeat(5, minmax(0, 1fr));
                gap: 25px;
                padding: 0 20px;

            }

            .product-card {
                background: white;
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
                transition: all 0.3s;
                width: 100%;
                position: relative;
            }

            .product-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            }

            .product {
                background-color: #ffffff;
                border-radius: 12px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.06);
                padding: 15px;
                transition: transform 0.2s ease, box-shadow 0.2s ease;
                height: 320px; /* Fixed height */
                display: flex;
                flex-direction: column;
                overflow: hidden; /* Prevent content overflow */
            }

            .product:hover {
                transform: translateY(-5px);
                box-shadow: 0 4px 14px rgba(0, 123, 255, 0.2);
            }

            .product-img {
                height: 250px;
                position: relative;
                overflow: hidden;
            }

            .product-img img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.3s;
            }

            .product-badge {
                position: absolute;
                top: 15px;
                left: 15px;
                background: #28A745;
                color: white;
                padding: 5px 15px;
                border-radius: 4px;
                font-size: 12px;
                font-weight: 600;
            }

            .product-info {
                padding: 20px;
            }

            .product-category {
                color: #6C757D;
                font-size: 14px;
                margin-bottom: 8px;
            }

            .product-title {
                font-size: 16px;
                font-weight: 600;
                margin-bottom: 12px;
                height: 40px;
                overflow: hidden;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
            }

            .product-price {
                display: flex;
                align-items: center;
                gap: 10px;
                margin-bottom: 15px;
            }

            .current-price {
                font-size: 18px;
                font-weight: 700;
                color: #2C7FBE;
            }

            .original-price {
                font-size: 14px;
                color: #6C757D;
                text-decoration: line-through;
            }

            .product-actions {
                display: flex;
                gap: 10px;
            }

            .add-to-cart {
                background: #2C7FBE;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                flex-grow: 1;
                transition: background 0.3s;
                text-align: center;
                text-decoration: none;
            }

            .add-to-cart:hover {
                background: #1e6ba5;
            }

            .wishlist {
                width: 40px;
                height: 40px;
                border: 1px solid #ddd;
                border-radius: 5px;
                background: white;
                cursor: pointer;
                color: #6C757D;
                transition: all 0.3s;
            }

            .wishlist:hover {
                color: red;
                border-color: red;
            }

            .no-products {
                grid-column: 1 / -1;
                text-align: center;
                padding: 50px 0;
            }

            .product-content {
                flex: 1;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
            }

            .product h4 {
                font-size: 15px;
                margin: 0;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
                line-height: 1.4;
                padding-bottom: 8px;
            }

            .product p {
                font-size: 15px;
                font-weight: bold;
                color: #007bff;
                margin: 0;
                padding-top: 8px;
                border-top: 1px solid #eee;
            }

            a.product-link {
                text-decoration: none;
                color: inherit;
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


            .toast {
                position: fixed;
                top: 20px;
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
            int totalPages = (int) request.getAttribute("totalPage"); // You can calculate based on total products

            int startPage = Math.max(1, currentPage - 2);
            int endPage = Math.min(totalPages, currentPage + 2);
            String[] filters = request.getParameterValues("filter");
            List<Product> productList = (List<Product>) request.getAttribute("ProductList");
            List<String> catList = (List<String>) request.getAttribute("catList");

            String message = (String) request.getAttribute("Message");

            if (message != null) {%>
        <div id="toast" class="toast">
            <%= message%>
        </div>
        <% }%>
        <!-- Header -->
        <header class="header">
            <div class="mov-bar-container">
                <div class="mov-bar">
                    <div class="header-container">
                        <a href="Home.jsp" class= "logo">
                            <img src="Image/OKLOGOO.png" style="width:100%;" alt="OKNOTPROBLEM">
                        </a>
                        <form method="GET" class="search-bar" id="searchForm">
                            <button type="submit" class="search-icon-btn">
                                <i class="fas fa-search search-icon"></i>
                            </button>
                            <input type="text" placeholder="Search for products..." id="searchInput" name="search" value="<%= request.getParameter("search") != null ? request.getParameter("search") : ""%>" >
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


            <div class="product-grid">
                <% if (productList != null && !productList.isEmpty()) {
                        for (Product p : productList) {%>
                <div class="product-card">
                    <a href="ProductDetail?id=<%= p.getProductId()%>" class="product-link">
                        <div class="product-img">
                            <img src="getImage?name=<%= p.getProductId()%>" alt="<%= p.getProductName()%>">
                            <span class="product-badge">Sale</span>
                        </div>
                    </a>
                    <div class="product-info">
                        <p class="product-category"><%= p.getCategory()%></p>
                        <h3 class="product-title"><%= p.getProductName()%></h3>
                        <div class="product-price">
                            <span class="current-price">RM <%= String.format("%.2f", p.getUnitPrice())%></span>

                        </div>
                        <div class="product-actions">
                            <%
                                String currentUrl = request.getRequestURL().toString();
                                currentUrl = currentUrl.substring(0, currentUrl.length() - 4);
                                String queryString = request.getQueryString();
                                if (queryString != null) {
                                    currentUrl += "?" + queryString;
                                }
                            %>

                            <form Action="AddToCart"  class="add-to-cart" method="POST">
                                <input type="hidden" name="url" value="<%=currentUrl%>">
                                <input type="hidden" name="qty" value="1">
                                <input type="hidden" name="productId" value="<%= p.getProductId()%>">
                                <input type="submit" value ="Add to Cart" class="add-to-cart"  style="width:100%;font-size:15px; height:30px">
                            </form>    
                        </div>
                    </div>

                </div>
                <% }
                } else { %>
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


    </body>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Check for empty search parameter and remove it
            const url = new URL(window.location.href);
            const params = url.searchParams;

            // Check if 'search' parameter exists and is empty
            if (params.has('search') && params.get('search') === '') {
                params.delete('search');

                // Replace the URL without reloading if there are other parameters
                if (params.toString()) {
                    window.history.replaceState({}, '', url.pathname + '?' + params.toString());
                } else {
                    window.history.replaceState({}, '', url.pathname);
                }
            }
        });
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

        // Navbar scroll effect
        window.addEventListener("scroll", function () {
            let movBar = document.querySelector(".mov-bar");
            let navBar = document.querySelector(".ok"); // 🛠️ Fix here: You called it 'ok' but it's actually navbar?
            let logo = document.querySelector(".logo");

            if (window.scrollY > 50) {
                movBar.style.width = "100%";
                movBar.style.top = "0";
                movBar.style.borderRadius = "0";
                navBar.style.borderRadius = "0";
                logo.style.width = "10%";
                logo.style.height = "15%";
                logo.style.marginTop = "1.4%";
            } else {
                movBar.style.width = "85%";
                movBar.style.top = "5%";
                movBar.style.borderRadius = "5px";
                navBar.style.borderRadius = "0px 0px 5px 5px";
                logo.style.width = "10%";
                logo.style.height = "15%";
                logo.style.marginTop = "-1%"; // 🛠️ Fix: use marginTop not margintop
            }
        });

    </script>

</html>
