<%-- 
    Document   : UserDetail
    Created on : Apr 17, 2025, 12:47:18 AM
    Author     : LENOVO IDEAPAD
--%>

<%@page import="com.sporty.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Details | Admin Panel</title>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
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

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Roboto', sans-serif;
            }

            body {
                background-color: #f8fafc;
                color: var(--darker-gray);
            }

            .container {
                max-width: 1000px;
                margin: 0 auto;
                padding: 30px 20px;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 15px;
                border-bottom: 1px solid var(--medium-gray);
            }

            .page-title {
                font-size: 28px;
                font-weight: 600;
                color: var(--dark-blue);
            }

            .back-link {
                display: inline-flex;
                align-items: center;
                color: var(--primary-blue);
                text-decoration: none;
                font-weight: 500;
                margin-bottom: 20px;
            }

            .back-link i {
                margin-right: 8px;
            }

            .user-card {
                background: var(--white);
                border-radius: 10px;
                box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
                overflow: hidden;
                padding: 30px;
            }

            .user-header {
                display: flex;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 20px;
                border-bottom: 1px solid var(--medium-gray);
            }

            .user-avatar {
                width: 80px;
                height: 80px;
                border-radius: 50%;
                background-color: var(--lighter-blue);
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 25px;
                color: var(--primary-blue);
                font-size: 32px;
                font-weight: 500;
            }

            .user-info {
                flex: 1;
            }

            .user-name {
                font-size: 24px;
                font-weight: 600;
                margin-bottom: 5px;
                color: var(--darker-gray);
            }

            .user-email {
                color: var(--dark-gray);
                margin-bottom: 10px;
                display: flex;
                align-items: center;
            }

            .user-email i {
                margin-right: 8px;
                font-size: 14px;
            }

            .user-role {
                display: inline-block;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: 500;
                text-transform: uppercase;
            }

            .role-admin {
                background-color: var(--danger-light);
                color: var(--danger-red);
                border: 1px solid #fecaca;
            }

            .role-user {
                background-color: #ecfdf5;
                color: #059669;
                border: 1px solid #a7f3d0;
            }

            .user-details {
                display: grid;
                grid-template-columns: repeat(2, 1fr);
                gap: 20px;
            }

            .detail-group {
                margin-bottom: 20px;
            }

            .detail-label {
                font-size: 13px;
                text-transform: uppercase;
                color: var(--dark-gray);
                letter-spacing: 0.5px;
                margin-bottom: 6px;
                display: block;
                font-weight: 500;
            }

            .detail-value {
                font-size: 16px;
                font-weight: 500;
                padding: 10px 0;
                border-bottom: 1px solid var(--medium-gray);
            }

            .action-buttons {
                display: flex;
                justify-content: flex-end;
                gap: 15px;
                margin-top: 30px;
                padding-top: 20px;
                border-top: 1px solid var(--medium-gray);
            }
            .delBtnContainer{
                display: flex;
                justify-content: flex-end;
                margin-top: 0px;
                padding-top: 20px;
            }
            .btn {
                padding: 10px 20px;
                border-radius: 6px;
                font-weight: 500;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s ease;
                text-decoration: none;
                font-size: 14px;
            }

            .btn i {
                margin-right: 8px;
                font-size: 14px;
            }

            .btn-edit {
                background-color: var(--primary-blue);
                color: var(--white);
                border: 1px solid var(--primary-blue);
            }

            .btn-edit:hover {
                background-color: var(--dark-blue);
                border-color: var(--dark-blue);
            }
            .btn-delete {
                background-color: var(--white);
                color: var(--danger-red);
                border: 1px solid var(--danger-red);
            }

            .btn-delete:hover {
                background-color: var(--danger-light);
            }
            .btn-unban {
                background-color: var(--white);
                color: var(--success-green);
                border: 1px solid var(--success-green);
            }

            .btn-unban:hover {
                background-color: var(--success-light);
            }
            .editInput{
                border: none;
                border-radius: 5px;
                color:black;
                font-size:medium;
                margin:5px;
                padding:5px;
                width:100%;
            }
            .editAddress{
                display: none;
            }
            .status-active {
                background-color: var(--success-light);
                color: var(--success-green);
                border: 1px solid #a7f3d0;
            }

            .status-banned {
                background-color: var(--danger-light);
                color: var(--danger-red);
                border: 1px solid #fecaca;
            }
            .user-status {
                display: inline-block;
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: 500;
                text-transform: uppercase;
                margin-left: 10px;
            }
        </style>
    </head>
    <body>
        <%
            User user = (User) request.getAttribute("user");
            String statusClass = "";
            if (user.getStatus() != null) {
                switch (user.getStatus().toLowerCase()) {
                    case "available":
                        statusClass = "status-active";
                        break;
                    case "ban":
                        statusClass = "status-banned";
                        break;
                    default:
                        statusClass = "";
                }
            }
        %>
        <div class="container">
            <a href="UserList" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Users
            </a>

            <div class="header">
                <h1 class="page-title">User Details</h1>
            </div>

            <div class="user-card">

                <div class="user-header">
                    <div class="user-avatar"><%= user.getLastName().charAt(0)%></div>
                    <div class="user-info">
                        <h2 class="user-name"><%= user.getLastName() + " " + user.getFirstName()%></h2>
                        <div class="user-email">
                            <i class="fas fa-envelope"></i> <%= user.getEmail()%>
                        </div>
                        <span class="user-role role-user"><%= user.getRole()%></span>
                        <span class="user-status <%= statusClass%>"><%= user.getStatus() != null ? user.getStatus() : "N/A"%></span>
                    </div>
                </div>
                <form action="UserDetailUpdate" method="POST">
                    <div class="user-details">
                        <div class="detail-group">
                            <span class="detail-label">User ID</span>
                            <div class="detail-value"><%= user.getUserId()%></div>
                        </div>
                        <div class="detail-group">
                            <span class="detail-label">Registration Date</span>
                            <div class="detail-value"><%=  String.valueOf(user.getCreatedAt()).substring(0, 10)%></div>
                        </div>
                        <div class="detail-group">
                            <span class="detail-label">First Name</span>
                            <div class="detail-value"><input class="editInput" name="FirstName" value="<%= user.getFirstName()%>" disabled required></div>
                        </div>

                        <div class="detail-group">
                            <span class="detail-label">Last Name</span>
                            <div class="detail-value"><input class="editInput" name="LastName" value="<%= user.getLastName()%>" disabled required></div>
                        </div>
                        <div class="detail-group">
                            <span class="detail-label">Role</span>
                            <div class="detail-value" id="RoleDetail"><input class="editInput" name="LastName" value="<%= user.getRole()%>" disabled required></div>
                            <select name="Role" id="role" style="display:none; width:130px; height: 35px; border-radius: 10px;">
                                <option value="Member" <%= "Member".equals(user.getRole()) ? "selected" : ""%>>Member</option>
                                <option value="Staff" <%= "Staff".equals(user.getRole()) ? "selected" : ""%>>Staff</option>
                                <option value="Admin" <%= "Admin".equals(user.getRole()) ? "selected" : ""%>>Admin</option>
                            </select>
                        </div>
                        <%
                            String status = user.getStatus();
                            String number;
                            String address;
                            if (user.getAddress() != null) {
                                number = user.getAddress().getPhoneNumber() != null ? user.getAddress().getPhoneNumber() : "-";
                                if (user.getAddress().getStreet() != null) {
                                    address = user.getAddress().getStreet() + ",<br>"
                                            + user.getAddress().getCity() + ",<br>"
                                            + user.getAddress().getState() + ",<br>"
                                            + user.getAddress().getPostalCode() + ",<br>"
                                            + user.getAddress().getCountry();
                                } else {
                                    address = "-";
                                }
                            } else {
                                number = "-";
                                address = "-";
                            }%>
                        <div class="detail-group">
                            <span class="detail-label">Email</span>
                            <div class="detail-value"><input class="editInput" name="Email" type="email" value="<%=user.getEmail()%>" disabled required></div>
                        </div>
                        <div class="detail-group">
                            <span class="detail-label">Phone Number</span>
                            <div class="detail-value">
                                <input id="phoneNumber" class="editInput" name="PhoneNumber" value="<%=number%>" disabled <%=user.getAddress() != null ? user.getAddress().getPhoneNumber() != null ? "" : "required" : ""%>>
                            </div>
                        </div>



                        <div class="detail-group">
                            <span class="detail-label">Address</span>
                            <div class="detail-value"><div class="address" style="color:black;
                                                           font-size:medium;
                                                           margin:5px;
                                                           padding:5px;"><%= address%></div>
                                <div class="editAddress">
                                    <br><input id="street" class="editInput" name="Street" placeholder="Street" value="<%=user.getAddress() != null ? user.getAddress().getStreet() != null ? user.getAddress().getStreet() : "" : ""%>"><br>
                                    <input id="city" class="editInput" name="City" placeholder="City" value="<%= user.getAddress() != null ? user.getAddress().getCity() != null ? user.getAddress().getCity() : "" : ""%>"><br>
                                    <input id="state" class="editInput" name="State" placeholder="State" value="<%= user.getAddress() != null ? user.getAddress().getState() != null ? user.getAddress().getState() : "" : ""%>"><br>
                                    <input id="postalCode" class="editInput" name="PostalCode" placeholder="Postal Code" value="<%= user.getAddress() != null ? user.getAddress().getPostalCode() != null ? user.getAddress().getPostalCode() : "" : ""%>"><br>
                                    <input id="country" class="editInput" name="Country" placeholder="Country" value="<%= user.getAddress() != null ? user.getAddress().getCountry() != null ? user.getAddress().getCountry() : "" : ""%>">
                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="action-buttons">
                        <button class="btn btn-edit" <%=status.equals("BAN") ? "disabled" : ""%>><i class="fas fa-edit"></i> Edit User</button>
                        <button class="btn btn-edit" style="display:none;">Back</button>
                        <button id="saveBtn" class="btn btn-edit" type="submit" style="display:none;">Save</button>
                    </div>

                    <%
                        String currentUrl = request.getRequestURL().toString();
                        currentUrl = currentUrl.substring(0, currentUrl.length() - 4);
                        String queryString = request.getQueryString();
                        if (queryString != null) {
                            currentUrl += "?" + queryString;
                        }
                    %>
                    <input type="hidden" name="returnUrl" value="<%=currentUrl%>">
                    <input type="hidden" name="UserId" value="<%= user.getUserId()%>">
                    <input type="hidden" name="AddressId" value="<%=user.getAddress() != null ? user.getAddress().getAddressId() : null%>">
                </form>

                <form Action="UserBan" method="POST">
                    <input type="hidden" name="returnUrl" value="<%=currentUrl%>">
                    <input type="hidden" name="UserId" value="<%= user.getUserId()%>">
                    <input type="hidden" name="Status" value="<%=status.equals("BAN") ? "Available" : "BAN"%>">
                    <div class="delBtnContainer">
                        <button id="delBtn" class="btn btn-<%=status.equals("BAN") ? "unban" : "delete"%>" type="submit"><i class="fas fa-<%=status.equals("BAN") ? "check" : "trash-alt"%>"></i><%=status.equals("BAN") ? "Unban" : "Ban"%> User</button>
                    </div>
                </form>    
            </div>
        </div>
    </body>
    <script>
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

            // Phone Number check
            if (phone === "") {
                valid = true; // Optional field
            } else if (!/^\d+$/.test(phone)) {
                valid = false;
                msg += "Phone number must contain only digits.\n";
            } else if (phone.length < 10 || phone.length > 11) {
                valid = false;
                msg += "Phone number must have 10 - 11 digits.\n";
            }

            // Address check
            if (filledCount > 0 && filledCount < 5) {
                valid = false;
                msg += "If you fill any address field, all address fields must be completed.\n";
            }

            if (!valid) {
                alert(msg);
                e.preventDefault(); // Block form submission
            }
        });

        const editButton = document.querySelector('.btn-edit');
        const deleteButton = document.getElementById("delBtn");
        const RoleData = document.getElementById("RoleDetail");
        const RoleInput = document.getElementById("role");
        const backButton = document.querySelectorAll('.btn-edit')[1];
        const saveButton = document.querySelectorAll('.btn-edit')[2];
        const editInputs = document.querySelectorAll('.editInput');
        const editAddress = document.querySelector('.editAddress');
        const Address = document.querySelector('.address');
        deleteButton.addEventListener('click', function (e) {
            const confirmDelete = confirm("Are you sure you want to delete this user?");
            if (!confirmDelete) {
                e.preventDefault(); // Cancel the deletion
            }
        });
        editButton.addEventListener('click', function (e) {
            e.preventDefault(); // Prevent form from submitting

            // Enable all input fields
            editInputs.forEach(input => {
                input.disabled = false;
                input.style.border = '1px solid black';
            });
            // Show address edit fields
            if (editAddress) {
                editAddress.style.display = 'block';

            }
            RoleData.style.display = 'none';
            RoleInput.style.display = 'block';
            // Hide Edit and Delete buttons
            Address.style.display = 'none';
            editButton.style.display = 'none';
            deleteButton.style.display = 'none';

            // Show Back and Save buttons
            backButton.style.display = 'inline-flex';
            saveButton.style.display = 'inline-flex';
        });

        backButton.addEventListener('click', function (e) {
            e.preventDefault(); // Prevent form from submitting
            window.location.reload();
        });
    </script>

</html>