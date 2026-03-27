<%@page import="com.sporty.model.User"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>User Profile</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f8f9fa;
            }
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
                --danger-red: #dc2626;
                --danger-light: #fef2f2;
                --success-green: #16a34a;
                --success-light: #ecfdf5;
            }

            .user-avatar {
                width: 300px;
                height: 300px;
                border-radius: 50%;
                background-color: var(--lighter-blue);
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 25px;
                color: var(--primary-blue);
                font-size: 32px;
                font-weight: 500;
                margin-left: 45px;
            }

            .profile-card {
                background: white;
                border-radius: 15px;
                padding: 2rem;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .btn-space {
                margin-right: 10px;
            }

            .table th {
                width: 30%;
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
        <%User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect("Login.jsp");
                return;
            }%>
        <header class="header" style=" margin-bottom:200px; ">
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
                            <%if (user.getRole().equals("Admin")) {%>
                            <a href="Admin/SalesReport" class="cart-icon">
                                <i class="fas fa-id-card"></i>
                                <span>Switch</span>
                                <span class="cart-badge"></span>
                            </a>
                            <%} else if (user.getRole().equals("Staff")) {%>
                            <a href="Admin/ProductList" class="cart-icon">
                                <i class="fas fa-id-card"></i>
                                <span>Switch</span>
                                <span class="cart-badge"></span>
                            </a><%}%>
                        </div>
                    </div>


                </div>
            </div>
        </header>
        <%
            String message = (String) request.getAttribute("emailError");
            if (message != null && !message.isEmpty()) {%>
        <div style="position: fixed;
             top: 20px;
             left: 50%;
             transform: translateX(-50%);
             background-color: #C30010;
             color: white;
             padding: 15px 30px;
             border-radius: 8px;
             box-shadow: 0px 0px 10px #00000033;
             font-weight: bold;
             font-size: 16px;
             z-index: 1000;
             animation: fadeOut 4s forwards;">
            <%= message%>
        </div>
        <% } %>

        <div class="container mt-5">
            <div class="profile-card">
                <div class="row">
                    <div class="col-md-4 text-center">
                        <%

                            if (user == null) {
                                response.sendRedirect("Login.jsp");
                                return;
                            }

                            String statusClass = "";
                            if (user.getStatus() != null) {
                                switch (user.getStatus().toLowerCase()) {
                                    case "available":
                                        statusClass = "text-success";
                                        break;
                                    case "ban":
                                        statusClass = "text-danger";
                                        break;
                                    default:
                                        statusClass = "text-muted";
                                }
                            }
                        %>
                        <div class="user-avatar"><%= user.getLastName().charAt(0)%></div>
                        <h4 class="mt-3"><i class="fas fa-user"></i> <%= user.getLastName() + " " + user.getFirstName()%></h4>
                        <p><i class="fas fa-user-tag"></i> USER_ROLE: <%= user.getRole()%></p>
                        <p><i class="fas fa-circle <%= statusClass%>"></i> Status: <span><%= user.getStatus() != null ? user.getStatus() : "N/A"%></span></p>
                        <div class="mt-3">
                            <a href="Logout" class="btn btn-danger btn-space"><i class="fas fa-sign-out-alt"></i> Logout</a>
                        </div>
                    </div>
                    <div class="col-md-8">

                        <h4><i class="fas fa-address-card"></i> Personal Information</h4><br>
                        <form action="UserEdit" method="post" id="profileForm">
                            <table class="table">
                                <tr><th><i class="fas fa-user"></i> First Name</th><td><input type="text" name="firstName" value="<%= user.getFirstName()%>" class="form-control" disabled required></td></tr>
                                <tr><th>&nbsp;&nbsp;&nbsp;Last Name</th><td><input type="text" name="lastName" value="<%= user.getLastName()%>" class="form-control" disabled required></td></tr>
                                <tr><th><i class="fas fa-envelope"></i> Email</th><td><input type="email" name="email" value="<%= user.getEmail()%>" class="form-control" disabled required></td></tr>
                            </table><br>

                            <h4><i class="fas fa-home"></i> Address</h4><br>
                            <table class="table">
                                <tr><th><i class="fas fa-map-marker-alt"></i> Street</th><td><input type="text" id="street" name="street" value="<%= user.getAddress() != null ? user.getAddress().getStreet() : ""%>" class="form-control" disabled></td></tr>
                                <tr><th><i class="fas fa-city"></i> City</th><td><input type="text" id="city" name="city" value="<%= user.getAddress() != null ? user.getAddress().getCity() : ""%>" class="form-control" disabled></td></tr>
                                <tr><th><i class="fas fa-map"></i> State</th><td><input type="text" id="state" name="state" value="<%= user.getAddress() != null ? user.getAddress().getState() : ""%>" class="form-control" disabled></td></tr>
                                <tr><th><i class="fas fa-mail-bulk"></i> Postal Code</th><td><input type="text" id="postalCode" name="postalCode" value="<%= user.getAddress() != null ? user.getAddress().getPostalCode() : ""%>" class="form-control" disabled></td></tr>
                                <tr><th><i class="fas fa-flag-usa"></i> Country</th><td><input type="text" id="country" name="country" value="<%= user.getAddress() != null ? user.getAddress().getCountry() : ""%>" class="form-control" disabled></td></tr>
                                <tr><th><i class="fas fa-phone"></i> Phone</th><td><input type="text" id="phoneNumber" name="phoneNumber" value="<%= user.getAddress() != null && user.getAddress().getPhoneNumber() != null ? user.getAddress().getPhoneNumber() : ""%>" class="form-control" disabled required></td></tr>
                            </table>

                            <button type="button" class="btn btn-primary me-2" id="editBtn">
                                <i class="fas fa-edit"></i> Edit Profile
                            </button>

                            <div id="editActions" style="display: none;">
                                <button type="submit" class="btn btn-success me-2" id="saveBtn">
                                    <i class="fas fa-save"></i> Save Changes
                                </button>
                                <button type="reset" class="btn btn-secondary me-2">
                                    <i class="fas fa-undo"></i> Reset
                                </button>
                                <button type="button" class="btn btn-danger" id="cancelBtn">
                                    <i class="fas fa-times"></i> Cancel
                                </button>
                            </div>
                        </form>

                        <h5 class="mt-4"><i class="fas fa-box"></i> Orders</h5>
                        <div class="btn-group mb-3" role="group">
                            <a href="TransactionHistory" class="btn btn-outline-success"><i class="fas fa-shopping-bag"></i> Check Order</a>
                            
                        </div>

                        <h5 class="mt-4"><i class="fas fa-cart-plus"></i> Shopping Cart</h5>
                        <a href="Cart" class="btn btn-success"><i class="fas fa-shopping-cart"></i> Cart</a>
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

        const editBtn = document.getElementById("editBtn");
        const editActions = document.getElementById("editActions");
        const profileForm = document.getElementById("profileForm");
        const cancelBtn = document.getElementById("cancelBtn");
        const formInputs = profileForm.querySelectorAll("input");
        let originalValues = [];

        editBtn.addEventListener("click", function () {
            formInputs.forEach((input, index) => {
                originalValues[index] = input.value;
                input.removeAttribute("disabled");
            });
            editActions.style.display = "inline-block";
            editBtn.style.display = "none";
        });

        cancelBtn.addEventListener("click", function () {
            formInputs.forEach((input, index) => {
                input.value = originalValues[index];
                input.setAttribute("disabled", true);
            });
            editActions.style.display = "none";
            editBtn.style.display = "inline-block";
        });

        document.getElementById("saveBtn").addEventListener("click", function (e) {
            const phone = document.getElementById("phoneNumber").value.trim();
            const street = document.getElementById("street").value.trim();
            const city = document.getElementById("city").value.trim();
            const state = document.getElementById("state").value.trim();
            const postalCode = document.getElementById("postalCode").value.trim();
            const country = document.getElementById("country").value.trim();

            const addressFields = [street, city, state, postalCode, country];
            const filledCount = addressFields.filter(val => val !== "").length;


            let valid = true;
            let msg = "";

            if (phone && !/^[0-9]{10,15}$/.test(phone)) {
                valid = false;
                msg += "- Phone must be 10 to 15 digits only.\n";
            }
            if (postalCode && !/^[0-9]{4,10}$/.test(postalCode)) {
                valid = false;
                msg += "- Postal Code must be 4 to 10 digits.\n";
            }
            if (filledCount > 0 && filledCount < 5) {
                valid = false;
                msg += "- If address is filled, all fields must be completed.\n";
            }

            if (!valid) {
                e.preventDefault();
                alert(msg);
            }

        });

    </script>
</html>
