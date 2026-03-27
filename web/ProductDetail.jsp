<%-- 
    Document   : ProductDetail
    Created on : Apr 13, 2025, 4:42:30 AM
    Author     : LENOVO IDEAPAD
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sporty.model.*"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Product Detail</title>
        <style>
            * {
                box-sizing: border-box;
            }
            a.product-link{
                text-decoration: none;
                color: black;
            }
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                padding: 0;
                background: #f4f4f4;
                color: #333;
            }

            .container {
                max-width: 1200px;
                margin: 2rem auto;
                padding: 2rem;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .product-detail {
                display: flex;
                gap: 2rem;
                flex-wrap: wrap;
            }

            .product-image {
                flex: 1 1 400px;
            }

            .product-image img {
                width: 100%;
                border-radius: 10px;
                object-fit: cover;
            }

            .product-info {
                flex: 2 1 500px;
                display: flex;
                flex-direction: column;
            }

            .product-info h1 {
                font-size: 2rem;
                margin: 0;
            }

            .category {
                color: #777;
                font-size: 0.95rem;
                margin-top: 0.3rem;
            }

            .price {
                color: #2196F3;
                font-size: 1.5rem;
                font-weight: bold;
                margin: 1rem 0;
            }

            .stock {
                color: #4caf50;
                font-weight: bold;
            }

            .description {
                margin-top: 1rem;
                font-size: 1rem;
                line-height: 1.6;
                color: #555;
            }

            .details {
                margin-top: 1.5rem;
                font-size: 0.95rem;
            }

            .details div {
                margin-bottom: 0.5rem;
            }

            .actions {
                margin-top: 2rem;
                display: flex;
                align-items: center;
                gap: 1rem;
                flex-wrap: wrap;
            }

            .quantity-selector input {
                width: 50px;
                padding: 0.4rem;
                text-align: center;
            }

            .btn {
                padding: 0.8rem 1.5rem;
                border: none;
                border-radius: 6px;
                font-size: 1rem;
                cursor: pointer;
                transition: 0.2s;
            }

            .btn-cart {
                background-color: #ff9800;
                color: #fff;
            }

            .btn-cart:hover {
                background-color: #fb8c00;
            }

            .btn-buy {
                background-color: #2196F3;
                color: #fff;
            }

            .btn-buy:hover {
                background-color: #1976D2;
            }

            /* Review Section */
            .review-section {
                margin-top: 3rem;
                border-top: 1px solid #ccc;
                padding-top: 2rem;
            }

            .review-section h2 {
                margin-bottom: 1rem;
            }

            .review {
                margin-bottom: 1.5rem;
                padding: 1rem;
                background: #fafafa;
                border-radius: 8px;
                border: 1px solid #ddd;
            }

            .review .stars {
                color: #fbc02d;
                margin-bottom: 0.5rem;
            }

            .review p {
                margin: 0.3rem 0;
            }

            /* Other Products */
            .other-products {
                margin-top: 4rem;
            }

            .other-products h2 {
                margin-bottom: 1rem;
            }

            .product-list {
                display: grid;
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                gap: 1.5rem;
            }

            .product-card {
                background: #fff;
                border: 1px solid #ddd;
                border-radius: 10px;
                padding: 1rem;
                text-align: center;
                transition: 0.2s;
            }

            .product-card:hover {
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            }

            .product-card img {
                max-width: 100%;
                height: 150px;
                object-fit: cover;
                border-radius: 6px;
            }

            .product-card .name {
                font-size: 16px;
                font-weight: 600;
                margin: 0.5rem 0;
                height: 40px;
                overflow: hidden;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
            }

            .product-card .price {
                color: #2196F3;
            }

            @media (max-width: 768px) {
                .product-detail {
                    flex-direction: column;
                }

                .actions {
                    flex-direction: column;
                }
            }
            .btn-back{
                text-decoration: none;
                font-size: 17px;
                width: 70px;
                height:40px;
                color:white;
                margin:10px;
                pading:5px;
                border-radius: 5px;
                background-color:#49A4FF;
                border-color: rgba(0,0,0,0);
                cursor: pointer;
            }
            .btn-back:hover{
                background-color:#339AFF;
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
            .seeall{
                text-decoration: none;
                color:#2196F3;
                margin: 10px;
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
        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>
    <body>
        <%

            Product product = (Product) request.getAttribute("product");
            List<Product> suggestProduct = (List<Product>) request.getAttribute("suggestProduct");
            List<Comment> commentList = (List<Comment>) request.getAttribute("commentList");

            String message = (String) request.getAttribute("Message");

            if (message != null) {%>
        <div id="toast" class="toast">
            <%= message%>
        </div>
        <% }%>
        <header class="header">
            <div class="mov-bar-container">
                <div class="mov-bar">
                    <div class="header-container">
                        <a href="Home.jsp" class= "logo">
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
        <div class="container" style="margin-top:10%;">
            <a href="Product" ><button class="btn-back">back</button></a>
            <!-- Product Detail -->
            <div class="product-detail">
                <div class="product-image">
                    <img src="getImage?name=<%= product.getProductId()%>" alt="Product">
                </div>
                <div class="product-info">
                    <h1><%= product.getProductName()%></h1>
                    <div class="category">Category: <%= product.getCategory()%></div>
                    <div class="price">RM <%= String.format("%.2f", product.getUnitPrice())%></div>
                    <div class="stock">In Stock: <%= product.getStockQuantity()%></div>

                    <p class="description">
                        <%= product.getDesciption()%>
                    </p>

                    <div class="details">
                        <div>Weight: <%= product.getWeight()%>kg</div>
                        <div>Height: <%= product.getHeight()%>cm</div>
                    </div>
                    <%
                        String currentUrl = request.getRequestURL().toString();
                        currentUrl = currentUrl.substring(0, currentUrl.length() - 4);
                        String queryString = request.getQueryString();
                        if (queryString != null) {
                            currentUrl += "?" + queryString;
                        }
                    %>
                    <div class="actions">

                        <form Action="AddToCart"  class="actions" method="POST">
                            <input type="hidden" name="url" value="<%=currentUrl%>">
                            <label>Quantity:</label><input type="number" name="qty" min="1" max="25" value="1">
                            <input type="hidden" name="productId" value="<%= product.getProductId()%>">
                            <input type="submit" value ="Add to Cart" class="btn btn-cart">

                        </form>
                        <form Action="CheckOut"  class="actions" method="POST">
                            <input type="hidden" name="Items" value="<%= product.getProductId() %>_1_null"/>
                            <input type="submit" value ="Buy Now" class="btn btn-buy">
                        </form>
                    </div>
                </div>
            </div>

            <!-- Reviews -->
            <div class="review-section">
                <h2>Customer Reviews</h2>
                <a href="ProductComment?id=<%=product.getProductId()%>" class="seeall">see all</a>
                <%if (commentList != null && !commentList.isEmpty()) {

                        int j = 0;
                        for (Comment c : commentList) {
                            int rate = c.getRating();

                %>
                <div class="review">
                    <div class="stars"> <%for (int i = 0; i < rate; i++) {%>⭐<%}%></div>
                    <p><strong><%=c.getUserId()%></strong></p>
                    <p><%=c.getCommentText()%></p>
                </div>
                <%  j++;
                        if (j > 3) {
                            break;
                        }
                    }
                } else {%>
                <div class="review">
                    <h4>No Review</h4>
                </div>
                <%}%>
                <!-- Other Products -->
                <div class="other-products">
                    <h2>Products You May Like</h2>
                    <div class="product-list">
                        <%int i = 0;
                            for (Product p : suggestProduct) {
                                if (p.getProductId().equals(product.getProductId())) {
                                    continue;
                                }
                        %>
                        <a href="ProductDetail?id=<%= p.getProductId()%>" class="product-link">
                            <div class="product-card">
                                <img src="getImage?name=<%= p.getProductId()%>" alt="Product">
                                <div class="name"><%= p.getProductName()%></div>
                                <div class="price">RM <%= String.format("%.2f", p.getUnitPrice())%></div>
                            </div></a>
                            <% i++;
                                    if (i >= 10) {
                                        break;
                                    }
                                }
                            %>
                    </div>
                </div>

            </div>
        </div>
    </body>
    <script>
        window.addEventListener("scroll", function () {
            let movBar = document.querySelector(".mov-bar");
            let ok = document.querySelector(".ok");
            let logo = document.querySelector(".logo");
            // Get original positions from CSS
            const originalMovBarWidth = "85%";
            const originalMovBarheight = "15%";
            const originalMovBarTop = "5%";
            const originalMovBarRadius = "5px";
            const originalMovBartop = "-20px";
            const originalNavBarRadius = "0px 0px 5px 5px";
            const originalNavBarHeight = "22.5%";
            const originalNavBarSize = "22.5%";
            const originalLogoSize = "-1%";
            const originalLogoWidth = "10%";
            const originalLogoHeight = "15%";

            if (window.scrollY > 50) {
                // Scrolled state
                movBar.style.width = "100%";
                movBar.style.top = "0";
                movBar.style.borderRadius = "0";
                navBar.style.borderRadius = "0";
                logo.style.width = "10%";
                logo.style.height = "15%";
                logo.style.marginTop = "1.4%";
            } else {
                // Reset to original positions
                movBar.style.width = originalMovBarWidth;
                movBar.style.top = originalMovBarTop;
                movBar.style.borderRadius = originalMovBarRadius;
                navBar.style.borderRadius = originalNavBarRadius;
                logo.style.width = originalLogoWidth;
                logo.style.height = originalLogoHeight;
                logo.style.margintop = originalLogoSize;
            }
        });
    </script>
</html>

