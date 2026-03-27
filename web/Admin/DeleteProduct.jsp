<%@page import="com.sporty.model.Product"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Delete Product</title>
    <style>
        body {
            background-color: #c7c7c7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .confirm-box {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
            max-width: 500px;
            width: 100%;
            text-align: center;
            font-family: Arial, sans-serif;
        }

        .confirm-box h2 {
            font-family: 'Times New Roman', Times, serif;
            color: #000000;
            margin-bottom: 20px;
        }

        .confirm-box p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        .confirm-box form {
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .confirm-box input[type="submit"],
        .confirm-box button {
            background-color: #b00000;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }

        .confirm-box input[type="submit"]:hover,
        .confirm-box button:hover {
            background-color: #7d1919;
        }
    </style>
</head>
<body>
    <div class="confirm-box">
        <%
            String id = request.getParameter("id");
        %>
        <h2>Delete Product</h2>
        <p>Are you sure you want to delete <strong>Product ID: <%= id %></strong>?</p>

        <form method="post" action="${pageContext.request.contextPath}/Admin/DeleteProduct">
            <input type="hidden" name="id" value="<%= id %>">
            <input type="submit" value="Confirm">
            <button type="button" onclick="window.location.href='../Admin/ProductList';">Cancel</button>
        </form>
    </div>
</body>
</html>
