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
        <title>add to cart</title>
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

            body {
                font-family: 'Arial', sans-serif;
                margin: 0;
                padding: 20px;
                background-color: #fff;
            }

            .cart-container {
                max-width: 1200px;
                margin: 0px auto;
                margin-top: 10%;
                display: flex;
                flex-direction: column;
                border:1px solid black;
                border-radius: 10px;
            }

            .cart-items {
                background: white;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-bottom: 30px;
            }

            .cart-item {
                display: flex;
                align-items: center;
                padding: 20px 0;
                border-bottom: 1px solid #eee;
            }

            .item-image {
                width: 100px;
                height: 100px;
                object-fit: cover;
                margin-right: 20px;
                border-radius: 4px;
            }

            .item-details {
                flex-grow: 1;
            }

            .quantity-controls {
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .quantity-btn {
                width: 30px;
                height: 30px;
                border: 1px solid #ddd;
                background: white;
                border-radius: 4px;
                cursor: pointer;
                text-decoration: none;
                color:black;
            }

            .quantity-input {
                width: 50px;
                text-align: center;
                border: 1px solid #ddd;
                padding: 5px;
            }

            .remove-btn {
                background: none;
                border: none;
                color: var(--dark-gray);
                cursor: pointer;
                margin-left: 20px;
            }

            .order-summary {
                background: white;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-top: 20px;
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
            }

            .total-price {
                font-size: 1.2em;
                font-weight: bold;
            }

            .checkout-btn {
                width: 100%;
                padding: 15px;
                background: var(--secondary);
                color: white;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 1.1em;
            }

            @media (max-width: 768px) {
                .cart-item {
                    flex-direction: column;
                    align-items: flex-start;
                }

                .item-image {
                    margin-bottom: 15px;
                }

                .quantity-controls {
                    width: 100%;
                    justify-content: space-between;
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

            .cart-header {
                display: flex;
                justify-content: space-between;
                padding: 15px 20px;
                background: white;
                border-radius: 4px;
                margin: 15px 0;
                font-weight: 600;
                border-bottom: 2px solid #ddd;
            }

            .cart-item {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 15px 20px;
                border-bottom: 1px solid #eee;
            }

            .product-details {
                flex: 2;
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .unit-price {
                flex: 1;
                text-align: center;
            }

            .quantity {
                flex: 1;
                text-align: center;
            }

            .total-price {
                flex: 1;
                text-align: center;
            }

            .actions {
                flex: 1;
                display: flex;
                gap: 10px;
                justify-content: center;
            }

            .item-image {
                width: 80px;
                height: 80px;
                object-fit: cover;
            }

            .similar-btn {
                background: var(--primary);
                color: white;
                border: none;
                padding: 5px 10px;
                border-radius: 4px;
                cursor: pointer;
            }

            @media (max-width: 768px) {
                .cart-header {
                    display: none;
                }

                .cart-item {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 15px;
                }

                .product-details {
                    width: 100%;
                }

                .unit-price,
                .quantity,
                .total-price,
                .actions {
                    width: 100%;
                    text-align: left;
                }
            }

            .order-summary {
                background: white;
                padding: 25px;
                border-radius: 8px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
                margin-top: 30px;
            }

            .order-summary h2 {
                margin-top: 0;
                padding-bottom: 15px;
                border-bottom: 1px solid #eee;
                font-size: 1.5em;
                color: #333;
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

            .checkout-btn:disabled {
                background: #ccc;
                cursor: not-allowed;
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
            List<Product> productList = (List<Product>) request.getAttribute("ProductList");
            List<Integer> itemQty = (List<Integer>) request.getAttribute("itemQty");
            List<String> cartItemId = (List<String>) request.getAttribute("CartItemId");
        %>
        <form action="CheckOut" method="POST">
        <div class="cart-container">
            <div class="cart-header">
                <input type="checkbox" id="select-all" />
                <div class="product-details">Product</div>
                <div class="unit-price">Unit Price (RM)</div>
                <div class="quantity">Quantity</div>
                <div class="total-price">Total Price (RM)</div>
                <div class="actions">Actions</div>
            </div>
            <div class="cart-items">
                <!-- Cart Item 1 -->
                <%if (productList != null && !productList.isEmpty()) {
                        int i = 0;
                        for (Product p : productList) {
                %>
                    <div class="cart-item">
                        <input type="checkbox" class="select-product" name="Items" value="<%= p.getProductId() %>_<%= itemQty.get(i) %>_<%= cartItemId.get(i) %>"/>
                        <div class="product-details">
                            <img src="getImage?name=<%= p.getProductId()%>" alt="Product" class="item-image">
                            <div class="item-info">
                                <h3><%= p.getProductName()%></h3>
                                <p>Weight: <%= p.getWeight()%> | Height: <%= p.getHeight()%></p>
                            </div>
                        </div>
                        <div class="unit-price"><%= p.getUnitPrice()%></div>
                        <div class="quantity">
                            <div class="quantity-controls">
                                <a class="quantity-btn minus" href="CartItemQty?action=minus&Qty=<%=itemQty.get(i)%>&cartItemId=<%=cartItemId.get(i)%>">-</a>
                                <input type="number" class="quantity-input" value="<%=itemQty.get(i)%>" min="1" disabled>
                                <a class="quantity-btn plus" href="CartItemQty?action=plus&Qty=<%=itemQty.get(i)%>&cartItemId=<%=cartItemId.get(i)%>">+</a>
                            </div>
                        </div>
                        <div class="total-price"><%= String.format("%.2f", p.getUnitPrice() * itemQty.get(i))%></div>
                        <div class="actions">
                            <a class="remove-btn" href="CartItemRemove?id=<%=cartItemId.get(i)%>" onclick="return confirm('Are you sure you want to remove this item form cart?');"><i class="fas fa-trash"></i></a>
                        </div>
                        <%i++;%>
                    </div>


                    <%}%>

                    <%} else {%>
                    <div style="flex-direction: column;
                    align-items: flex-start;">
                        <h1 style="text-align: center;width: 100%;">No item in cart</h1>
                    </div>
                    <%}%>
            </div>
        </div>
        <!-- Order Summary Section -->
        <div class="order-summary">
            <h2>Order Summary</h2>
            <div class="price-breakdown">
                <div class="price-row">
                    <span>Subtotal (<span id="item-count">0 items</span>)</span>
                    <span>RM <span id="subtotal">0.00</span></span>
                </div>
                <div class="price-row">
                    <span>Shipping Fee</span>
                    <span>RM <span id="shipping-fee">5.00</span></span>
                </div>
                <div class="price-row">
                    <span>Tax (6%)</span>
                    <span>RM <span id="tax">0.00</span></span>
                </div>
            </div>
            <div class="price-row total-price">
                <span>Total</span>
                <span>RM <span id="total-price">5.00</span></span>
            </div>
            <button type="submit" class="checkout-btn" disabled>Proceed to Checkout</button>
        </div>
        </form>
        <script>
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





            // "Select All" functionality
            const selectAllCheckbox = document.getElementById('select-all');
            const productCheckboxes = document.querySelectorAll('.select-product');

            selectAllCheckbox.addEventListener('change', function () {
                productCheckboxes.forEach(chk => {
                    chk.checked = selectAllCheckbox.checked;
                });
            });

            // Function to update all prices when quantity changes or items are selected
            function updatePrices() {
                let subtotal = 0;
                let itemCount = 0;
                let selectedItems = [];

                document.querySelectorAll('.cart-item').forEach(item => {
                    const checkbox = item.querySelector('.select-product');
                    if (checkbox.checked) {
                        const price = parseFloat(item.querySelector('.unit-price').textContent);
                        const quantity = parseInt(item.querySelector('.quantity-input').value);
                        const total = price * quantity;

                        subtotal += total;
                        itemCount += quantity;
                        selectedItems.push(item.querySelector('.select-product').value);
                    }
                });

                // Calculate other values
                const shipping = itemCount > 0 ? 5.00 : 0.00;
                const tax = subtotal * 0.06;
                const total = subtotal + shipping + tax;

                // Update display
                document.getElementById('item-count').textContent = itemCount + ' ' + (itemCount === 1 ? 'item' : 'items');
                        document.getElementById('subtotal').textContent = subtotal.toFixed(2);
                        document.getElementById('tax').textContent = tax.toFixed(2);
                        document.getElementById('total-price').textContent = total.toFixed(2);

                        // Update hidden input with selected items (for form submission)
                        const selectedItemsInput = document.createElement('input');
                        selectedItemsInput.type = 'hidden';
                        selectedItemsInput.name = 'selectedItems';
                        selectedItemsInput.value = selectedItems.join(',');

                        // Remove old hidden input if exists
                        const oldInput = document.querySelector('input[name="selectedItems"]');
                        if (oldInput) {
                            oldInput.remove();
                        }

                        // Add new hidden input to form
                        document.querySelector('form').appendChild(selectedItemsInput);

                        // Enable/disable checkout button
                        const checkoutBtn = document.querySelector('.checkout-btn');
                        checkoutBtn.disabled = itemCount === 0;
                    }

// Initialize event listeners
                    function initEventListeners() {
                        // Quantity changes
                        document.querySelectorAll('.quantity-input').forEach(input => {
                            input.addEventListener('change', updatePrices);
                        });

                        // Checkbox changes
                        document.getElementById('select-all').addEventListener('change', function () {
                            document.querySelectorAll('.select-product').forEach(checkbox => {
                                checkbox.checked = this.checked;
                            });
                            updatePrices();
                        });

                        document.querySelectorAll('.select-product').forEach(checkbox => {
                            checkbox.addEventListener('change', function () {
                                // Check if all products are selected
                                const allChecked = [...document.querySelectorAll('.select-product')].every(chk => chk.checked);
                                document.getElementById('select-all').checked = allChecked;
                                updatePrices();
                            });
                        });

                        // Initial calculation
                        updatePrices();
                    }

// Initialize when DOM is loaded
                    document.addEventListener('DOMContentLoaded', initEventListeners);
        </script>
    </body>
</html>