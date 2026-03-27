<%@page import="com.sporty.model.User"%>
<%@page import="com.sporty.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Product Input Form</title>
        <style>
            /* Updated Navigation Bar Styles */
            .nav-container {
                width: 100%;
                display: flex;
                justify-content: center;
                background-color: #2c3e50;
                padding: 24px 0;
                position: sticky;
                top: 0;
                z-index: 1000;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            .nav-links {
                display: flex;
                gap: 15px;
                max-width: 1200px;
                width: 100%;
                justify-content: center;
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
                font-family: 'Segoe UI', Arial, sans-serif;
            }

            .nav-links a:hover {
                background-color: #34495e;
                transform: translateY(-2px);
            }

            .nav-links a.active {
                background-color: #3498db;
                font-weight: bold;
            }

            /* Main body styles */
            body {
                font-family: 'Segoe UI', Arial, sans-serif;
                background-color: #c7c7c7;
                margin: 0;
                padding: 0;
            }

            /* Ensure form elements inherit font */
            input, textarea, select, button {
                font-family: inherit;
            }

            .background-image h1 {
                text-align: center;
                font-family: 'Segoe UI', Arial, sans-serif;
                color: #000000;
                margin: 60px;
            }

            /* Form container styles */
            form {
                position: relative;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
                background-color: white;
                max-width: 900px;
                margin: 20px auto;
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 8px;
            }

            /* Input field styles */
            input[type="text"],
            input[type="file"] {
                width: 450px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
            }

            input[type="number"] {
                width: 200px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
            }

            textarea {
                width: 450px;
                min-height: 150px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
                font-family: 'Segoe UI', Arial, sans-serif;
            }

            input[type="submit"] {
                background-color: #b00000;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                float: right;
                font-family: 'Segoe UI', Arial, sans-serif;
            }

            input[type="submit"]:hover {
                background-color: #7d1919;
                float: right;
            }

            /* Image drop area styles */
            #drop-area {
                margin: 10px 0px;
                border: 2px dashed #ccc;
                text-align: center;
                height: 250px;
                font-size: 18px;
                position: relative;
                cursor: pointer;
                display: flex;
                justify-content: center;
                align-items: center;
                color: #aaa;
                font-family: 'Segoe UI', Arial, sans-serif;
                box-sizing: border-box;
            }

            #drop-area img {
                max-width: 100%;
                max-height: 100%;
                object-fit: cover;
                display: none;
            }

            #fileInput {
                display: none;
            }

            /* Form layout styles */
            .form-container {
                display: flex;
                flex-wrap: wrap;
                gap: 30px;
                justify-content: center;
                align-items: flex-start;
            }

            .form-left,
            .form-right {
                gap: 15px;
                flex: 1 1 300px;
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            .row {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
            }

            .row input {
                width: 100%;
                flex: 1;
            }

            input[type="text"],
            input[type="number"],
            textarea {
                width: 100%;
                box-sizing: border-box;
            }

            /* Close button styles */
            .close-btn {
                top: 30px;
                right: 30px;
                position: absolute;
                background: none;
                border: none;
                font-size: 24px;
                font-weight: bold;
                cursor: pointer;
                color: #666;
                transition: color 0.2s;
                font-family: 'Segoe UI', Arial, sans-serif;
            }

            .close-btn:hover {
                color: red;
            }

            /* Toast notification styles */
            .toast {
                position: fixed;
                top: 80px;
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
                font-family: 'Segoe UI', Arial, sans-serif;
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
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>

    <body>
        <!-- Navigation Bar -->
        <%
            User user = (User) session.getAttribute("user");
        %>
        <div class="nav-container">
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

        <form action="AddProduct" method="post" enctype="multipart/form-data">
            <div class="background-image">
                <h1>Add Product</h1>
                <% String message = (String) request.getAttribute("successMessage"); %>
                <% if (message != null) {%>
                <div id="toast" class="toast">
                    <%= message%>
                </div>
                <% }%>
                <a href="ProductList"> <button type="button" class="close-btn">×</button> </a>

                <div class="form-container">
                    <div class="form-left">
                        <input type="text" id="productName" name="productName" placeholder="Product Name" required>
                        <input type="text" id="category" name="category" required placeholder="Category">

                        <div class="row">
                            <input type="number" id="unitPrice" name="unitPrice" step="0.01" required
                                   placeholder="Unit Price($)">
                            <input type="number" id="stockQuantity" name="stockQuantity" required
                                   placeholder="Stock Quantity">
                        </div>

                        <textarea id="description" name="description" rows="4" required
                                  placeholder="Description"></textarea>
                    </div>

                    <div class="form-right">
                        <div class="row">
                            <input type="number" id="weight" name="weight" step="0.01" required
                                   placeholder="Weight(kg)">
                            <input type="number" id="height" name="height" step="0.01" required
                                   placeholder="Height(cm)">
                        </div>

                        <!-- Product Image -->
                        <div id="drop-area">
                            <p id="drop-text">Drag & Drop Image Here</p>
                            <img id="preview" src="" />
                            <input type="file" id="fileInput" name="productImage" accept="image/*" required>
                        </div>
                    </div>
                </div>

                <input type="submit" value="Add Product">
            </div>
        </form>

        <script>
            const dropArea = document.getElementById("drop-area");
            const fileInput = document.getElementById("fileInput");
            const previewImage = document.getElementById("preview");
            const dropText = document.getElementById("drop-text");

            // Allow dragover event to allow dropping files
            dropArea.addEventListener("dragover", (event) => {
                event.preventDefault();
                dropArea.style.borderColor = "green";
            });

            dropArea.addEventListener("dragleave", () => {
                dropArea.style.borderColor = "#ccc";
            });

            // Handle drop event
            dropArea.addEventListener("drop", (event) => {
                event.preventDefault();
                dropArea.style.borderColor = "#ccc";
                let file = event.dataTransfer.files[0];

                if (file && file.type.startsWith("image/")) {
                    // Update the file input with the dropped file
                    fileInput.files = event.dataTransfer.files;
                    previewFile(file); // Preview the file
                }
            });

            // Trigger file input click when the drop area is clicked
            dropArea.addEventListener("click", () => {
                fileInput.click();
            });

            // Handle file input change (if file is selected manually)
            fileInput.addEventListener("change", () => {
                let file = fileInput.files[0];
                if (file && file.type.startsWith("image/")) {
                    previewFile(file); // Preview the selected file
                }
            });

            // Function to display the image preview
            function previewFile(file) {
                const reader = new FileReader();
                reader.readAsDataURL(file);
                reader.onloadend = () => {
                    previewImage.src = reader.result;
                    previewImage.style.display = "block";
                    dropText.style.display = "none";
                };
            }

            // Form submission event (validate file before submit)
            document.querySelector("form").addEventListener("submit", (event) => {
                const file = fileInput.files[0];
                if (!file) {
                    alert("Please select an image file before submitting.");
                    event.preventDefault(); // Prevent form submission if no file is selected
                }
            });
        </script>
    </body>
</html>