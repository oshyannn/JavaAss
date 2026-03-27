<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sporty.model.User"%>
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
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <title>About Us | OKNOPROBLEM</title>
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
                font-family: 'Poppins', 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            body {
                background-color: var(--light);
                color: var(--dark);
                line-height: 1.6;
                padding-top: 80px; /* For fixed header */
            }

            /* Header Styles */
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
                width: 10%;
                height: 15%;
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

            /* About Content Styles */
            .about-hero {
                background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                            url('https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80');
                background-size: cover;
                background-position: center;
                height: 400px;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                color: white;
                margin-bottom: 60px;
            }

            .about-hero-content h1 {
                font-size: 3rem;
                margin-bottom: 20px;
            }

            .about-hero-content p {
                font-size: 1.2rem;
                max-width: 700px;
                margin: 0 auto;
            }

            .about-container {
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 20px;
            }

            .about-section {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 40px;
                margin-bottom: 60px;
                align-items: center;
            }

            .about-text h2 {
                font-size: 2rem;
                color: var(--primary);
                margin-bottom: 20px;
            }

            .about-text p {
                margin-bottom: 15px;
                color: #555;
                line-height: 1.8;
            }

            .highlight {
                color: var(--secondary);
                font-weight: 600;
            }

            .about-image {
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            }

            .about-image img {
                width: 100%;
                height: auto;
                display: block;
            }

            .team-section {
                text-align: center;
                margin-bottom: 60px;
            }

            .section-title {
                margin-bottom: 40px;
            }

            .section-title h2 {
                font-size: 2.5rem;
                color: var(--primary);
                margin-bottom: 15px;
            }

            .section-title p {
                color: var(--gray);
                max-width: 700px;
                margin: 0 auto;
            }

            .team-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
                gap: 30px;
            }

            .team-member {
                background: white;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s;
            }

            .team-member:hover {
                transform: translateY(-10px);
            }

            .member-img {
                height: 300px;
                overflow: hidden;
            }

            .member-img img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.5s;
            }

            .team-member:hover .member-img img {
                transform: scale(1.1);
            }

            .member-info {
                padding: 20px;
            }

            .member-info h3 {
                color: var(--primary);
                margin-bottom: 5px;
            }

            .member-info p {
                color: var(--secondary);
                font-weight: 500;
                margin-bottom: 15px;
            }

            .social-links {
                display: flex;
                justify-content: center;
                gap: 15px;
            }

            .social-links a {
                color: var(--dark);
                width: 35px;
                height: 35px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.3s;
            }

            .social-links a:hover {
                background: var(--primary);
                color: white;
            }

            /* Values Section */
            .values-section {
                background: #f9f9f9;
                padding: 60px 0;
                margin-bottom: 60px;
            }

            .values-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 30px;
                max-width: 1200px;
                margin: 0 auto;
                padding: 0 20px;
            }

            .value-card {
                background: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
                text-align: center;
                transition: transform 0.3s;
            }

            .value-card:hover {
                transform: translateY(-5px);
            }

            .value-icon {
                font-size: 2.5rem;
                color: var(--primary);
                margin-bottom: 20px;
            }

            .value-card h3 {
                color: var(--primary);
                margin-bottom: 15px;
            }

            /* Footer Styles */
            .footer {
                background-color: var(--dark);
                color: white;
                padding: 60px 0 0;
                width: 100%;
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
                    margin-top: 15px;
                }

                .about-section {
                    grid-template-columns: 1fr;
                }

                .about-image {
                    order: -1;
                }

                .footer-container {
                    gap: 40px;
                }
            }

            @media (max-width: 768px) {
                .about-hero {
                    height: 300px;
                }

                .about-hero-content h1 {
                    font-size: 2rem;
                }

                .team-grid {
                    grid-template-columns: 1fr;
                }

                .footer-container {
                    grid-template-columns: 1fr;
                    gap: 30px;
                }
            }
        </style>
    </head>
    <body>
        <% User user = (User) session.getAttribute("user"); %>
        
        <!-- Header -->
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

        <!-- Hero Section -->
        <section class="about-hero">
            <div class="about-hero-content">
                <h1>About OKNOPROBLEM</h1>
                <p>Your trusted partner for quality sports equipment since 2010</p>
            </div>
        </section>

        <!-- About Section -->
        <div class="about-container">
            <section class="about-section">
                <div class="about-text">
                    <h2>Our Story</h2>
                    <p>Founded in 2010, <span class="highlight">OKNOPROBLEM</span> began as a small sports equipment store with a big vision - to make quality sports gear accessible to everyone. What started as a single storefront has grown into a leading online and physical retailer serving athletes across the country.</p>
                    <p>Our founders, former professional athletes themselves, recognized the need for affordable, high-performance equipment that could help athletes of all levels reach their potential.</p>
                    <p>Today, we're proud to serve over 100,000 customers annually with an extensive catalog of products across all major sports categories.</p>
                </div>
                <div class="about-image">
                    <img src="https://images.unsplash.com/photo-1547347298-4074fc3086f0?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80" alt="Our store">
                </div>
            </section>

            <section class="about-section">
                <div class="about-image">
                    <img src="https://images.unsplash.com/photo-1520333789090-1afc82db536a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1471&q=80" alt="Our mission">
                </div>
                <div class="about-text">
                    <h2>Our Mission</h2>
                    <p>At <span class="highlight">OKNOPROBLEM</span>, we believe sports have the power to transform lives. Our mission is to equip athletes with the gear they need to perform at their best, regardless of their skill level or budget.</p>
                    <p>We carefully test and select every product in our inventory to ensure it meets our high standards for quality, performance, and value.</p>
                    <p>Our team of sports enthusiasts is always available to provide expert advice and help you find the perfect equipment for your needs.</p>
                </div>
            </section>
 </div>

        <!-- Footer -->
        <footer class="footer">
            <div class="footer-container">
                <div class="footer-about">
                    <a href="#" class="footer-logo">OK<span>NOPROBLEM</span></a>
                    <p>Your one-stop shop for all sports equipment and apparel. We provide high-quality products for sports enthusiasts of all levels.</p>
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
                    <img src="Image/OKLOGOO.png" alt="OKNOTPROBLEM" width="240" height="210">
                </div>
            </div>

            <div class="footer-bottom">
                <p>&copy; 2025 OKNOPROBLEM. All Rights Reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a></p>
            </div>
        </footer>

        <script>
            // Header scroll effect
            window.addEventListener("scroll", function () {
                let movBar = document.querySelector(".mov-bar");
                let logo = document.querySelector(".logo");
                
                // Get original positions from CSS
                const originalMovBarWidth = "85%";
                const originalMovBarTop = "5%";
                const originalMovBarRadius = "5px";
                const originalLogoWidth = "10%";
                const originalLogoHeight = "15%";

                if (window.scrollY > 50) {
                    // Scrolled state
                    movBar.style.width = "100%";
                    movBar.style.top = "0";
                    movBar.style.borderRadius = "0";
                    logo.style.width = "10%";
                    logo.style.height = "15%";
                    logo.style.marginTop = "1.4%";
                } else {
                    // Reset to original positions
                    movBar.style.width = originalMovBarWidth;
                    movBar.style.top = originalMovBarTop;
                    movBar.style.borderRadius = originalMovBarRadius;
                    logo.style.width = originalLogoWidth;
                    logo.style.height = originalLogoHeight;
                    logo.style.marginTop = "1%";
                }
            });

            // Clear search bar
            document.getElementById("close-icon").addEventListener("click", function () {
                document.getElementById("search-bar").value = "";
            });

            // Mobile menu toggle
            const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
            const navMenu = document.querySelector('.nav-menu');

            if (mobileMenuBtn && navMenu) {
                mobileMenuBtn.addEventListener('click', () => {
                    navMenu.classList.toggle('active');
                });
            }
        </script>
    </body>
</html>