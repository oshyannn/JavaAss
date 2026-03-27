<%@page import="com.sporty.model.Address"%>
<%@page import="com.sporty.model.Product"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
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
        <title>Checkout</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary: #2C7FBE;
                --secondary: #55B0FF;
                --light-gray: #f5f5f5;
                --dark-gray: #666;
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

            /* Navigation */
            .main-nav {
                background-color: var(--primary);
                border-radius: 0px 0px 5px 5px;
                height:30%;
            }

            .nav-container {
                margin: 0 auto;
                padding: 0 20px;
                width: 80%;
                margin-top: -2.5%;
                display: flex;
                justify-content: center;
            }

            .nav-menu {
                display: flex;
                list-style: none;
                padding: 0;
                margin: 0;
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

            /* Checkout Page Styles */
            .checkout-container {
                max-width: 1200px;
                margin: 100px auto 50px;
                display: flex;
                gap: 30px;
            }

            .checkout-left {
                flex: 2;
            }

            .checkout-right {
                flex: 1;
            }

            .checkout-section {
                background: white;
                padding: 25px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-bottom: 20px;
            }

            .section-title {
                margin-top: 0;
                padding-bottom: 15px;
                border-bottom: 1px solid #eee;
                font-size: 1.3em;
                color: #333;
            }

            /* Address Section */
            .address-options {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            .address-card {
                border: 1px solid #ddd;
                padding: 15px;
                border-radius: 5px;
                cursor: pointer;
                transition: all 0.3s;
            }


            .address-card h4 {
                margin: 0 0 10px 0;
            }

            .address-card p {
                margin: 5px 0;
                color: #555;
            }

            /* Payment Method */
            .payment-options {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            .payment-card {
                border: 1px solid #ddd;
                padding: 15px;
                border-radius: 5px;
                cursor: pointer;
                transition: all 0.3s;
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .payment-card.selected {
                border-color: var(--primary);
                background-color: rgba(44, 127, 190, 0.05);
            }

            .payment-icon {
                font-size: 24px;
                color: var(--primary);
            }

            .payment-details {
                flex: 1;
            }

            .payment-details h4 {
                margin: 0 0 5px 0;
            }

            .payment-details p {
                margin: 0;
                color: #555;
                font-size: 0.9em;
            }

            /* Recipient Info */
            .form-group {
                margin-bottom: 15px;
            }

            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: 500;
            }

            .form-group input {
                width: 100%;
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 16px;
            }

            /* Order Summary */
            .order-items {
                margin: 15px 0;
            }

            .order-item {
                display: flex;
                justify-content: space-between;
                padding: 10px 0;
                border-bottom: 1px solid #eee;
            }

            .order-item-info {
                display: flex;
                gap: 15px;
            }

            .order-item-img {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 4px;
            }

            .order-item-details h4 {
                margin: 0 0 5px 0;
                font-size: 0.95em;
            }

            .order-item-details p {
                margin: 0;
                color: #555;
                font-size: 0.85em;
            }

            .order-item-price {
                font-weight: 500;
            }

            .price-breakdown {
                margin: 20px 0;
                padding: 15px 0;
                border-top: 1px solid #eee;
                border-bottom: 1px solid #eee;
            }

            .price-row {
                display: flex;
                justify-content: space-between;
                margin: 10px 0;
                font-size: 0.95em;
            }

            .price-row span:first-child {
                color: #666;
            }

            .price-row.total-price {
                font-size: 1.2em;
                font-weight: bold;
                margin: 20px 0;
            }

            .price-row.total-price span:last-child {
                color: var(--secondary);
                font-size: 1.3em;
            }

            .checkout-btn {
                width: 100%;
                padding: 15px;
                background: var(--secondary);
                color: white;
                border: none;
                border-radius: 4px;
                font-size: 1.1em;
                font-weight: 600;
                cursor: pointer;
                transition: background 0.3s;
                margin-top: 10px;
            }

            .checkout-btn:hover {
                background: #2F9EFF;
            }

            @media (max-width: 768px) {
                .checkout-container {
                    flex-direction: column;
                    margin-top: 80px;
                }

                .checkout-left, .checkout-right {
                    width: 100%;
                }
            }
        </style>
    </head>
    <body>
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

        <%
            Address address = (Address) request.getAttribute("address");
            List<Product> productList = (List<Product>) request.getAttribute("ProductList");
            int[] itemQty = (int[]) request.getAttribute("itemQty");
            String[] cartIds = (String[]) request.getAttribute("cartId");
            double subtotal = 0.0;

            if (productList != null && !productList.isEmpty()) {
                for (int i = 0; i < productList.size(); i++) {
                    subtotal += productList.get(i).getUnitPrice() * itemQty[i];
                }
            }

            double shippingFee = 5.00;
            double discount = subtotal > 100 ? shippingFee : 0.0;
            double tax = subtotal * 0.06;
            double total = subtotal + shippingFee + tax - discount;
        %>

        <form action="PaymentServlet" method="POST">
            <div class="checkout-container" style="margin-top:10%;">
                <div class="checkout-left">
                    <!-- Delivery Address Section -->
                    <div class="checkout-section">
                        <h2 class="section-title">Delivery Address</h2>
                        <div class="address-options">
                            <label class="address-card">
                                <%if(address!=null){%>
                                <input type="radio" name="addressId" value="<%=address.getAddressId()%>" checked hidden>
                                <h4>Shippping Address</h4>
                                <p><%=address.getStreet()%></p>
                                <p><%=address.getCity()%></p>
                                <p><%=address.getState()%></p>
                                <p><%=address.getPostalCode()%></p>
                                <p><%=address.getCountry()%></p>
                                <p>Phone: <%=address.getPhoneNumber() %></p>
                                <%}else{%>
                                <p>No address</p>
                                <%}%>
                            </label>
                        </div>
                    </div>

                    <!-- Payment Method Section -->
                    <div class="checkout-section">
                        <h2 class="section-title">Payment Method</h2>
                        <div class="payment-options">
                            <label class="payment-card selected">
                                <input type="radio" name="paymentMethod" value="card" checked hidden>
                                <i class="far fa-credit-card payment-icon"></i>
                                <div class="payment-details">
                                    <h4>Credit/Debit Card</h4>
                                    <p>Pay with Visa, Mastercard, or other credit cards</p>
                                </div>
                                <i class="fas fa-check-circle"></i>
                            </label>
                            <label class="payment-card">
                                <input type="radio" name="paymentMethod" value="pickup" hidden>
                                <i class="fas fa-store payment-icon"></i>
                                <div class="payment-details">
                                    <h4>Pick Up</h4>
                                    <p>Pay when you pick up your order</p>
                                </div>
                                <i class="fas fa-check-circle"></i>
                            </label>
                            <label class="payment-card">
                                <input type="radio" name="paymentMethod" value="ewallet" hidden>
                                <i class="fas fa-wallet payment-icon"></i>
                                <div class="payment-details">
                                    <h4>E-Wallet</h4>
                                    <p>Pay with your e-wallet account</p>
                                </div>
                                <i class="fas fa-check-circle"></i>
                            </label>
                        </div>
                    </div>

                    <!-- Recipient Information -->
                    <div class="checkout-section">
                        <h2 class="section-title">Recipient Information</h2>
                        <div class="form-group">
                            <label for="recipientName">Recipient's Name</label>
                            <input type="text" id="recipientName" name="recipientName" required>
                        </div>
                    </div>
                </div>

                <div class="checkout-right">
                    <!-- Order Summary Section -->
                    <div class="checkout-section">
                        <h2 class="section-title">Order Summary</h2>
                        <div class="order-items">
                            <% if (productList != null && !productList.isEmpty()) {
                                    for (int i = 0; i < productList.size(); i++) {
                                        Product p = productList.get(i);
                                        int quantity = itemQty[i];
                                        String cartId = cartIds[i];
                                        double itemTotal = p.getUnitPrice() * quantity;
                            %>
                            <div class="order-item">
                                <div class="order-item-info">
                                    <img src="getImage?name=<%= p.getProductId()%>" alt="<%= p.getProductName()%>" class="order-item-img">
                                    <div class="order-item-details">
                                        <h4><%= p.getProductName()%></h4>
                                        <p>Qty: <%= quantity%></p>
                                    </div>
                                </div>
                                <div class="order-item-price">RM <%= String.format("%.2f", itemTotal)%></div>
                                <input type="hidden" name="productId" value="<%= p.getProductId()%>">
                                <input type="hidden" name="productPrice" value="<%=itemTotal%>">
                                <input type="hidden" name="quantity" value="<%= quantity%>">
                                <input type="hidden" name="cartId" value="<%= cartId%>">
                            </div>
                            <% }
                            } else { %>
                            <p>No items in cart</p>
                            <% }%>
                        </div>

                        <div class="price-breakdown">
                            <div class="price-row">
                                <span>Subtotal (<%= productList != null ? productList.size() : 0%> items)</span>
                                <span>RM <span id="subtotal-display"><%= String.format("%.2f", subtotal)%></span></span>
                                <input type="hidden" id="subtotal" name="subtotal" value="<%= subtotal%>">
                            </div>
                            <div class="price-row">
                                <span>Shipping Fee</span>
                                <span>RM <span id="shipping-display"><%= String.format("%.2f", shippingFee)%></span></span>
                                <input type="hidden" id="shippingFee" name="shippingFee" value="<%= shippingFee%>">
                            </div>
                            <div class="price-row">
                                <span>Tax (6%)</span>
                                <span>RM <span id="tax-display"><%= String.format("%.2f", tax)%></span></span>
                            </div>
                            <div class="price-row">
                                <span>Discount</span>
                                <span>-RM <span id="discount-display"><%= String.format("%.2f", discount)%></span></span>
                                <input type="hidden" id="discount" name="discount" value="<%= discount%>">
                            </div>
                        </div>
                        <div class="price-row total-price">
                            <span>Total</span>
                            <span>RM <span id="total-display"><%= String.format("%.2f", total)%></span></span>
                            <input type="hidden" id="totalAmount" name="totalAmount" value="<%= total%>">
                        </div>
                        <button type="submit" class="checkout-btn">Place Order</button>
                    </div>
                </div>
            </div>
        </form>

        <script>
            // When scroll it down, the moving-bar will expands
            window.addEventListener("scroll", function () {
                let movBar = document.querySelector(".mov-bar");
                let ok = document.querySelector(".ok");
                let logo = document.querySelector(".logo");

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
                    movBar.style.width = "85%";
                    movBar.style.top = "5%";
                    movBar.style.borderRadius = "5px";
                    logo.style.width = "10%";
                    logo.style.height = "15%";
                    logo.style.marginTop = "1%";
                }
            });

            // Clear the words in the search bar after the user click close icon
            document.getElementById("close-icon").addEventListener("click", function () {
                document.getElementById("search-bar").value = "";
            });
            // Payment method selection
            document.querySelectorAll('.payment-card').forEach(card => {
                card.addEventListener('click', function () {
                    document.querySelectorAll('.payment-card').forEach(c => c.classList.remove('selected'));
                    this.classList.add('selected');
                    this.querySelector('input[type="radio"]').checked = true;
                });
            });
        </script>
    </body>
</html>