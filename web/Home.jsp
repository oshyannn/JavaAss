<%-- 
    Document   : Home
    Created on : Apr 6, 2025, 3:49:31 PM
    Author     : LENOVO IDEAPAD
--%>

<%@page import="com.sporty.model.Product"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sporty.model.User"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%@page isErrorPage="true"%>
<!DOCTYPE html>
<html lang="en">
    <%
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        response.setHeader("Pragma", "no-cache"); // HTTP 1.0
        response.setDateHeader("Expires", 0); // Proxies
    %>
    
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
            :root {
                --primary: #2C7FBE;
                --secondary: #FF6B00;
                --dark: #333;
                --light: #F8F9FA;
                --gray: #6C757D;
                --success: #28A745;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            body {
                background-color: var(--light);
                color: var(--dark);
                line-height: 1.6;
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

            /* Hero Section */
            /* Hero Section */
            .hero {
                height: 800px; /* Add fixed height */
                position: relative;
                overflow: hidden;
            }

            .hero-slides {
                position:relative;
                left:10%;
                width: 80%;
                height: 100%;
                margin-top: 9%;
                overflow: hidden;
            }

            .hero-slide {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                opacity: 0;
                transition: opacity 1s ease-in-out;
            }

            .hero-slide.active {
                opacity: 1;
            }

            .hero-background {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-size: cover;
                background-position: center;
                z-index: 1;
            }

            /* Navigation Arrows */
            .hero-nav {
                position: absolute;
                top: 50%;
                transform: translateY(-50%);
                z-index: 10;
                background: rgba(255,255,255,0.3);
                color: white;
                border: none;
                font-size: 24px;
                padding: 15px;
                cursor: pointer;
                border-radius: 50%;
                transition: all 0.3s;
            }

            .hero-nav:hover {
                background: rgba(255,255,255,0.6);
            }

            .hero-prev {
                left: 11%;
            }

            .hero-next {
                right: 11%;
            }

            /* Dots Navigation */
            .hero-dots {
                position: absolute;
                bottom: 20px;
                left: 50%;
                transform: translateX(-50%);
                z-index: 10;
                display: flex;
                gap: 10px;
            }

            .hero-dot {
                width: 12px;
                height: 12px;
                border-radius: 50%;
                background: rgba(255,255,255,0.5);
                cursor: pointer;
                transition: all 0.3s;
            }

            .hero-dot.active {
                background: white;
                transform: scale(1.2);
            }

            .highlight {
                color: var(--secondary); /* Your orange color */
            }

            .btn {
                display: inline-block;
                padding: 12px 30px;
                background-color: var(--secondary);
                color: white;
                text-decoration: none;
                border-radius: 30px;
                font-weight: 600;
                transition: all 0.3s;
            }

            .btn:hover {
                background-color: #e05e00;
                transform: translateY(-2px);
            }

            /* Categories */
            .categories {
                padding: 60px 0;
                background-color: white;
            }

            .section-title {
                text-align: center;
                margin-bottom: 40px;
            }

            .section-title h2 {
                font-size: 32px;
                color: var(--dark);
                margin-bottom: 15px;
            }

            .section-title p {
                color: var(--gray);
                max-width: 700px;
                margin: 0 auto;
            }

            .category-grid {
                display: grid;
                grid-template-columns: repeat(5,1fr);
                gap: 50px;
                width:90%;
                margin: 0 auto;
                padding: 0 20px;
            }


            .category-card {
                background-color: var(--light);
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s;
                text-decoration: none;
                color: var(--dark);
            }

            .category-card:hover {
                transform: translateY(-10px);
            }

            .category-img {
                height: 180px;
                background-size: cover;
                background-position: center;
            }

            .category-info {
                padding: 20px;
                text-align: center;
            }

            .category-info h3 {
                margin-bottom: 10px;
                font-size: 18px;
            }

            .category-info p {
                color: var(--gray);
                font-size: 14px;
            }

            /* Products */
            .products {
                padding: 60px 0;
                background-color: var(--light);
            }

            .product-grid {
                display: grid;
                grid-template-columns: repeat(5,20fr);
                gap: 15px;
                width:99%;
                margin: 0 auto;
                padding: 0 20px;
            }

            .product-card {
                background-color: white;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                transition: all 0.3s;
            }

            .product-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
            }

            .product-badge {
                position: absolute;
                top: 10px;
                left: 10px;
                background-color: var(--success);
                color: white;
                padding: 5px 10px;
                border-radius: 4px;
                font-size: 12px;
                font-weight: 600;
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

            .product-info {
                padding: 20px;
            }

            .product-category {
                color: var(--gray);
                font-size: 14px;
                margin-bottom: 5px;
            }

            .product-title {
                font-size: 18px;
                margin-bottom: 10px;
                font-weight: 600;
            }

            .product-price {
                display: flex;
                align-items: center;
                gap: 10px;
                margin-bottom: 15px;
            }

            .current-price {
                font-size: 20px;
                font-weight: 700;
                color: var(--primary);
            }

            .original-price {
                font-size: 16px;
                color: var(--gray);
                text-decoration: line-through;
            }

            .product-actions {
                display: flex;
                justify-content: space-between;
            }

            .add-to-cart {
                background-color: var(--primary);
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
                font-weight: 600;
                transition: background 0.3s;
                flex-grow: 1;
                margin-right: 10px;
            }

            .add-to-cart:hover {
                background-color: #1e6ba5;
            }


            /* Footer */
            .footer {
                background-color: var(--dark);
                color: white;
                padding: 60px 0 0;
                width: 100%

            }

            .footer-container {
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 20px;
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 120px;
            }

            .footer-logo {
                font-size: 24px;
                font-weight: 700;
                color: white;
                margin-bottom: 20px;
                display: block;
            }

            .footer-logo span {
                color: var(--secondary);
            }

            .footer-about p {
                margin-bottom: 20px;
                color: #bbb;
            }



            .footer-links h3 {
                font-size: 18px;
                margin-bottom: 20px;
                position: relative;
                padding-bottom: 10px;
            }

            .footer-links h3::after {
                content: '';
                position: absolute;
                left: 0;
                bottom: 0;
                width: 40px;
                height: 2px;
                background-color: var(--secondary);
            }

            .footer-links ul {
                list-style: none;
            }

            .footer-links li {
                margin-bottom: 10px;
            }

            .footer-links a {
                color: #bbb;
                text-decoration: none;
                transition: color 0.3s;
            }

            .footer-links a:hover {
                color: white;
            }

            .footer-newsletter p {
                color: #bbb;
                margin-bottom: 20px;
            }

            .newsletter-form {
                display: flex;
            }

            .newsletter-form input {
                flex-grow: 1;
                padding: 12px;
                border: none;
                border-radius: 4px 0 0 4px;
                outline: none;
            }

            .newsletter-form button {
                background-color: var(--secondary);
                color: white;
                border: none;
                padding: 0 20px;
                border-radius: 0 4px 4px 0;
                cursor: pointer;
                transition: background 0.3s;
            }

            .newsletter-form button:hover {
                background-color: #e05e00;
            }

            .footer-bottom {
                background-color: #222;
                padding: 20px 0;
                margin-top: 60px;
                text-align: center;
                color: #bbb;
                font-size: 14px;
            }

            .footer-bottom a {
                color: skyblue;
                text-decoration: none;
                transition: color 0.3s ease;
            }

            .footer-bottom a:hover {
                color: orange;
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

            .pagination-controls h1 {
                font-size: 18px;
                font-weight: 700;
                color: #2C7FBE; /* Primary blue color */
                text-transform: uppercase;
                letter-spacing: 1.5px;
                margin-bottom: 20px;
                border-bottom: 3px solid #FF6B00; /* Orange underline */
                display: inline-block;
                padding-bottom: 8px;
                transition: all 0.3s ease;
                margin-left: 45%;
                margin-top: 1%;

            }

            .pagination-controls h1:hover {
                color: #FF6B00;
                border-color: #2C7FBE;
                cursor: pointer;
            }

        </style>
    </head>

    <body>
        <% User user = (User) session.getAttribute("user");%>
        <!-- Header -->
        <!-- Header -->
        <header class="header">
            <div class="mov-bar-container">
                <div class="mov-bar">
                    <div class="header-container">
                        <a href="Home.jsp" class= "logo">
                            <img src="Image/OKLOGOO.png" style="width:100%;" alt="OKNOTPROBLEM">
                        </a>
                        <button class="mobile-menu-btn">
                            <i class="fas fa-bars"></i>
                        </button>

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

        <!-- Hero Section -->
        <!-- In your Hero Section -->
        <section class="hero">
            <div class="hero-slides">
                <!-- Slide 1 -->
                <div class="hero-slide active">
                    <div class="hero-background" style="background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('Image/olympic.jpg')"></div>
                    <div class="hero-content">
                        <h1>SPECIAL OFFER</h1>
                        <h2>Up to <span class="highlight">50%</span> OFF</h2>
                        <a href="#" class="btn">Shop Now</a>
                    </div>
                </div>

                <!-- Slide 2 -->
                <div class="hero-slide">
                    <div class="hero-background" style="background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('Image/olympicrun.jpg')"></div>
                    <div class="hero-content">
                        <h1>NEW COLLECTION</h1>
                        <h2>Spring <span class="highlight">2024</span></h2>
                        <a href="#" class="btn">Explore</a>
                    </div>
                </div>

                <!-- Slide 3 -->
                <div class="hero-slide">
                    <div class="hero-background" style="background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('Image/sports.jpg')"></div>
                    <div class="hero-content">
                        <h1>LIMITED TIME</h1>
                        <h2>Free <span class="highlight">Shipping</span></h2>
                        <a href="#" class="btn">Learn More</a>
                    </div>
                </div>
            </div>

            <!-- Navigation Arrows -->
            <button class="hero-nav hero-prev">&#10094;</button>
            <button class="hero-nav hero-next">&#10095;</button>

            <!-- Dots Navigation -->
            <div class="hero-dots"></div>

        </section>

        <!-- Categories Section -->
        <!-- Categories Section -->
        <section class="categories">
            <div class="section-title">
                <h2>Shop By Category</h2>
                <p>Find everything you need for your favorite sports and activities</p>
            </div>
            <%
                List<String> catList = (List<String>) request.getAttribute("catList");
            %>
            <div class="category-grid">
                <!-- Existing Categories -->
                <% if (catList != null && !catList.isEmpty()) {
                        int i = 0;
                        for (String p : catList) {%>
                <a href="Product?filter=<%=p%>" class="category-card">
                    <div class="category-info">
                        <h3><%=p%></h3>
                    </div>
                </a>
                <%i++;
                        if (i == 5) {
                            break;
                        }
                    }
                } else {%>
                <div class="category-info">
                    <h3>No Category</h3>
                </div>
                <%}%>
            </div>
        </section>

        <!--<!-- Top Sold -->
        <section class="products">
            <div class="section-title">
                <h2>TOP 5 BEST SELL</h2>
                <p>BUY IT FOR U, OR BUY FOR ME hehe</p>
            </div>

            <%
                List<Product> topProductList = (List<Product>) request.getAttribute("topProductList");
            %>
            <div class="product-grid">
                <% if (topProductList != null && !topProductList.isEmpty()) {
                        int i = 0;
                        for (Product p : topProductList) {%>
                <div class="product-card">
                    <div class="product-img">
                        <img src="getImage?name=<%= p.getProductId()%>" alt="<%= p.getProductName()%>">
                        <span class="product-badge">Sale</span>
                    </div>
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
                                if (user != null) {
                            %>

                            <form Action="AddToCart"  class="add-to-cart" method="POST">
                                <input type="hidden" name="url" value="<%=currentUrl%>">
                                <input type="hidden" name="qty" value="1">
                                <input type="hidden" name="productId" value="<%= p.getProductId()%>">
                                <input type="submit" value ="Add to Cart" class="add-to-cart"  style="width:100%;font-size:15px; height:30px">
                            </form>    <%}%> 
                        </div>
                    </div>
                </div>
                <% i++;
                        if (i == 15) {
                            break;
                        }
                    }
                } else {%>
                <div class="product-card">
                    <h1>No Sales</h1>
                </div>
                <%}%>
            </div>


        </section>
        <%
            List<Product> productList = (List<Product>) request.getAttribute("ProductList");
        %>
        <!-- Products Section -->
        <section class="products" style="background-color: white;">
            <div class="section-title">
                <h2>DAILY DISCOVER</h2>
                <p>Unleash Your Potential with Personalized Training</p>
            </div>

            <div class="product-grid">
                <% if (productList != null && !productList.isEmpty()) {
                        int i = 0;
                        for (Product p : productList) {%>
                <div class="product-card">
                    <div class="product-img">
                        <img src="getImage?name=<%= p.getProductId()%>" alt="<%= p.getProductName()%>">
                        <span class="product-badge">Sale</span>
                    </div>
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
                                if (user != null) {
                            %>

                            <form Action="AddToCart"  class="add-to-cart" method="POST">
                                <input type="hidden" name="url" value="<%=currentUrl%>">
                                <input type="hidden" name="qty" value="1">
                                <input type="hidden" name="productId" value="<%= p.getProductId()%>">
                                <input type="submit" value ="Add to Cart" class="add-to-cart"  style="width:100%;font-size:15px; height:30px">
                            </form>    <%}%> 
                        </div>
                    </div>
                </div>
                <% i++;
                        if (i == 15) {
                            break;
                        }
                    }
                } else {%>
                <div class="product-card">
                    <h1>No products Found</h1>
                </div>
                <%}%>
            </div>

            <div class="pagination-controls">
                <a href ="Product" ><h1>Check Out More...</h1></a>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="footer-container">
                <div class="footer-about">
                    <a href="#" class="footer-logo">OK<span>NOPROBLEM</span></a>
                    <p>Your one-stop shop for all sports equipment and apparel. We provide high-quality products for sports
                        enthusiasts of all levels.</p>

                </div>

                <div class="footer-links">
                    <h3>Shop</h3>
                    <ul>
                        <li><a href="#">All Sports</a></li>
                        <li><a href="#">Men</a></li>
                        <li><a href="#">Women</a></li>
                        <li><a href="#">Kids</a></li>
                        <li><a href="#">New Arrivals</a></li>
                    </ul>
                </div>

                <div class="footer-links">
                    <h3>Help</h3>
                    <ul>
                        <li><a href="#">Customer Service</a></li>
                        <li><a href="#">Track Order</a></li>
                        <li><a href="#">Returns & Exchanges</a></li>
                        <li><a href="#">Shipping Info</a></li>
                        <li><a href="#">FAQ</a></li>
                    </ul>
                </div>

                <div class="footer-icon">
                    <img src="Image/OKLOGOO.png"  alt="OKNOTPROBLEM"  width="240" height="210">
                </div>
            </div>

            <div class="footer-bottom">
                <p>&copy; 2025 OKNOPROBLEM. All Rights Reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of
                        Service</a></p>
            </div>
        </footer>

        <script>
            window.addEventListener('DOMContentLoaded', function () {
                let currentUrl = window.location.href;
                if (currentUrl.endsWith("Home.jsp")) {
                    let newUrl = currentUrl.replace("Home.jsp", "Home"); // remove ".jsp"
                    window.location.replace(newUrl); // Redirect to the new URL
                }
            });
            // Mobile Menu Toggle
            const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
            const navMenu = document.querySelector('.nav-menu');

            mobileMenuBtn.addEventListener('click', () => {
                navMenu.classList.toggle('active');
            });


            //When scroll it down, the moving-bar will expands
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



            // clear the words in the search bar after the user click close icon
            document.getElementById("close-icon").addEventListener("click", function () {
                document.getElementById("search-bar").value = ""; // Clear the search bar
            });

            // Auto-changing hero background

            document.addEventListener('DOMContentLoaded', function () {
                const slides = document.querySelectorAll('.hero-slide');
                const dotsContainer = document.querySelector('.hero-dots');
                let currentSlide = 0;
                let slideInterval;
                const slideDuration = 5000; // 5 seconds

                // Create dots navigation
                slides.forEach((slide, index) => {
                    const dot = document.createElement('div');
                    dot.classList.add('hero-dot');
                    if (index === 0)
                        dot.classList.add('active');
                    dot.addEventListener('click', () => goToSlide(index));
                    dotsContainer.appendChild(dot);
                });

                const dots = document.querySelectorAll('.hero-dot');

                // Navigation functions
                function goToSlide(index) {
                    // Reset all slides and dots
                    slides.forEach(slide => slide.classList.remove('active'));
                    dots.forEach(dot => dot.classList.remove('active'));

                    // Set new active slide and dot
                    currentSlide = index;
                    slides[currentSlide].classList.add('active');
                    dots[currentSlide].classList.add('active');

                    // Reset auto-slide timer
                    resetInterval();
                }

                function nextSlide() {
                    const nextIndex = (currentSlide + 1) % slides.length;
                    goToSlide(nextIndex);
                }

                function prevSlide() {
                    const prevIndex = (currentSlide - 1 + slides.length) % slides.length;
                    goToSlide(prevIndex);
                }

                // Auto-slide functionality
                function startInterval() {
                    slideInterval = setInterval(nextSlide, slideDuration);
                }

                function resetInterval() {
                    clearInterval(slideInterval);
                    startInterval();
                }

                // Event listeners for manual navigation
                document.querySelector('.hero-next').addEventListener('click', () => {
                    nextSlide();
                });

                document.querySelector('.hero-prev').addEventListener('click', () => {
                    prevSlide();
                });

                // Pause on hover
                const hero = document.querySelector('.hero');
                hero.addEventListener('mouseenter', () => {
                    clearInterval(slideInterval);
                });

                hero.addEventListener('mouseleave', () => {
                    startInterval();
                });

                // Initialize
                startInterval();
            });

            document.addEventListener('DOMContentLoaded', function () {
                const products = document.querySelectorAll('.product-card');
                const itemsPerPage = 15;
                let currentPage = 0;
                const totalPages = Math.ceil(products.length / itemsPerPage);
                const prevArrow = document.querySelector('.prev-arrow');
                const nextArrow = document.querySelector('.next-arrow');

                function updatePagination() {
                    // Show/hide products
                    products.forEach((product, index) => {
                        product.style.display =
                                (index >= currentPage * itemsPerPage &&
                                        index < (currentPage + 1) * itemsPerPage)
                                ? 'block' : 'none';
                    });

                    // Update button states
                    prevArrow.disabled = currentPage === 0;
                    nextArrow.disabled = currentPage >= totalPages - 1;
                }

                prevArrow.addEventListener('click', () => {
                    if (currentPage > 0) {
                        currentPage--;
                        updatePagination();
                    }
                });

                nextArrow.addEventListener('click', () => {
                    if (currentPage < totalPages - 1) {
                        currentPage++;
                        updatePagination();
                    }
                });

                // Initialize pagination
                updatePagination();
            });

            //addtocart
            function updatePrices() {
                let subtotal = 0;
                let itemCount = 0;
                const cartBadge = document.querySelector('.cart-badge');

                document.querySelectorAll('.cart-item').forEach(item => {
                    const price = parseFloat(item.querySelector('p').textContent.replace('RM', ''));
                    const quantity = parseInt(item.querySelector('.quantity-input').value);
                    subtotal += price * quantity;
                    itemCount += quantity;
                });

                // Toggle cart badge visibility
                cartBadge.style.display = itemCount > 0 ? 'flex' : 'none';

                // Rest of your existing calculations...
                const shipping = 5.00;
                const taxRate = 0.06;
                const tax = subtotal * taxRate;
                const total = subtotal + shipping + tax;

                // Update display   
                document.querySelector('.price-row span:first-child').textContent = `Subtotal (${itemCount} items)`;
                document.querySelectorAll('.price-row span')[1].textContent = `RM${subtotal.toFixed(2)}`;
                document.querySelectorAll('.price-row span')[3].textContent = `RM${shipping.toFixed(2)}`;
                document.querySelectorAll('.price-row span')[5].textContent = `RM${tax.toFixed(2)}`;
                document.querySelector('.total-price span:last-child').textContent = `RM${total.toFixed(2)}`;
            }
        </script>
    </body>

</html>