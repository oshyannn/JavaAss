<%@page import="com.sporty.model.User"%>
<%@page import="com.sporty.model.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Product</title>
        <style>
            textarea,
            input {
                font-family: Arial, Helvetica, sans-serif;
            }

            .background-image h1 {
                text-align: center;
                font-family: 'Times New Roman', Times, serif;
                color: #000000;
                margin: 50px;
            }

            body {
                background-color: #c7c7c7;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                margin: 0;
            }

            /*whole form size*/
            form {
                position: relative;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
                background-color: white;
                max-width: 900px;
                margin: 0;
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 8px;
            }

            /*other text field*/
            input[type="text"],
            input[type="file"] {
                width: 450px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
                /* background-color: #cedde3; */
            }

            /*num field*/
            input[type="number"] {
                width: 200px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
            }

            /*desciption field*/
            textarea {
                width: 450px;
                min-height: 150px;
                padding: 8px;
                margin: 8px 0;
                border-radius: 4px;
                border: 1px solid #ccc;

            }

            input[type="submit"],
            input[type="button"] {
                background-color: #b00000;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                float: right;
                margin: 1%;
            }
            input[type="submit"] :hover{
                background-color: #7d1919;
                float: right;
            }
            input[type="button"] :hover{
                background-color: #7d1919;
                float: right;
            }

            /*drop picture field*/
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
                font-family: Arial, Helvetica, sans-serif;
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
            }

            .close-btn:hover {
                color: red;
            }
        </style>
    </head>
    <body>
        <%
            Product product = (Product) request.getAttribute("product");
            User user = (User) session.getAttribute("user");
        %>
        <form id="editForm" method="post" action="${pageContext.request.contextPath}/Admin/EditProduct" enctype="multipart/form-data">
            <input type="hidden" name="productID" id="productID">
            <div class="background-image" >
                <a href="../ProductComment?id=<%=product.getProductId() %>" target="_blank">
                    <button type="button" class="">Comment Section</button>
                </a>
                <h1>Edit Product</h1>
                <a href="../Admin/ProductList">
                    <button type="button" class="close-btn">×</button>
                </a>

                <div class="form-container">
                    <div class="form-left">

                        <div class="product-block">
                            <input type="text" id="productName" name="productName" placeholder="Product Name" value="<%= product.getProductName()%>" required>
                            <input type="text" id="category" name="category" placeholder="Category" value="<%= product.getCategory()%>" required>

                            <div class="row">
                                <input type="number" id="unitPrice" name="unitPrice" step="0.01" min="0" placeholder="Unit Price($)" value="<%= product.getUnitPrice()%>" required>
                                <input type="number" id="stockQuantity" name="stockQuantity"  min="0" placeholder="Stock Quantity" value="<%= product.getStockQuantity()%>" required>
                            </div>

                            <textarea id="description" name="description" rows="4" placeholder="Description" required><%= product.getDesciption()%></textarea>
                        </div>
                    </div>

                    <div class="form-right">
                        <div class="row">
                            <input type="number" id="weight" name="weight" step="0.01" placeholder="Weight(kg)" min="0" value="<%= product.getWeight()%>" required>
                            <input type="number" id="height" name="height" step="0.01" placeholder="Height(cm)" min="0" value="<%= product.getHeight()%>" required>
                        </div>

                        <div id="drop-area">
                            <p id="drop-text">Drag & Drop Image Here</p>
                            <img id="preview" src="" />
                            <input type="file" id="fileInput" name="productImage" accept="image/*">
                        </div>
                    </div>
                </div>

                <input type="submit" value="Update Product">
                <%if(user.getRole().equals("Admin")){%>
                <input type="button" value="Delete Product" onclick="window.location = '../Admin/DeleteProduct?id=<%=product.getProductId()%>';">
                <%}%>
            </div>
        </form>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const urlParams = new URLSearchParams(window.location.search);
                const productId = urlParams.get('id');
                document.getElementById('productID').value = productId;

                // Load product data
                fetch('${pageContext.request.contextPath}/GetProduct?id=' + productId)
                        .then(response => {
                            if (!response.ok)
                                throw new Error('Failed to load product');
                            return response.json();
                        })
                        .then(data => {
                            document.getElementById('productName').value = data.productName;
                            document.getElementById('category').value = data.category;
                            document.getElementById('unitPrice').value = data.unitPrice;
                            document.getElementById('stockQuantity').value = data.stockQuantity;
                            document.getElementById('description').value = data.description;
                            document.getElementById('weight').value = data.weight;
                            document.getElementById('height').value = data.height;

                            if (data.imageUrl) {
                                document.getElementById('preview').src = data.imageUrl;
                                document.getElementById('preview').style.display = "block";
                                document.getElementById('drop-text').style.display = "none";
                            }
                        })
                        .catch(error => {
                            console.error("Error:", error);
                            /*alert("Failed to load product details");*/
                        });

                const dropArea = document.getElementById("drop-area");
                const fileInput = document.getElementById("fileInput");
                const previewImage = document.getElementById("preview");
                const dropText = document.getElementById("drop-text");

                dropArea.addEventListener("dragover", (event) => {
                    event.preventDefault();
                    dropArea.style.borderColor = "green";
                });

                dropArea.addEventListener("dragleave", () => {
                    dropArea.style.borderColor = "#ccc";
                });

                dropArea.addEventListener("drop", (event) => {
                    event.preventDefault();
                    dropArea.style.borderColor = "#ccc";
                    let file = event.dataTransfer.files[0];

                    if (file && file.type.startsWith("image/")) {
                        fileInput.files = event.dataTransfer.files;
                        previewFile(file);
                    }
                });

                dropArea.addEventListener("click", () => {
                    fileInput.click();
                });

                fileInput.addEventListener("change", () => {
                    let file = fileInput.files[0];
                    if (file && file.type.startsWith("image/")) {
                        previewFile(file);
                    }
                });

                function previewFile(file) {
                    const reader = new FileReader();
                    reader.readAsDataURL(file);
                    reader.onloadend = () => {
                        previewImage.src = reader.result;
                        previewImage.style.display = "block";
                        dropText.style.display = "none";
                    };
                }

                document.getElementById("editForm").addEventListener("submit", (event) => {
                    const file = fileInput.files[0];
                    if (!file && previewImage.src === "") {
                        alert("Please select an image file before submitting.");
                        event.preventDefault();
                    }
                });
            });

        </script>
    </body>

</html>
