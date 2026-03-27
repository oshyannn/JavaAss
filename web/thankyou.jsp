<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thank You for Your Purchase</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background-color: #f8f9fa;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

       

        .mov-bar-container {
            display: flex;
            justify-content: center;
            padding: 10px 0;
        }

        .mov-bar {
            width: 85%;
            background-color: rgb(234, 192, 137);
            border-radius: 5px;
            transition: all 0.5s;
        }

        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
        }

        .logo img {
            height: 40px;
            width: auto;
        }

        /* Thank You Content */
        .thank-you-container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .thank-you-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 600px;
            width: 100%;
            text-align: center;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .checkmark-circle {
            width: 100px;
            height: 100px;
            background: #28a745;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 25px;
        }

        .checkmark {
            color: white;
            font-size: 50px;
        }

        h1 {
            color: #28a745;
            margin-bottom: 20px;
            font-weight: 600;
        }

        p {
            color: #555;
            margin-bottom: 25px;
            font-size: 18px;
            line-height: 1.6;
        }

        .order-details {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin: 25px 0;
            text-align: left;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }

        .detail-label {
            color: #666;
            font-weight: 500;
        }

        .detail-value {
            color: #333;
            font-weight: 600;
        }

        .btn-container {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            padding: 12px 25px;
            border-radius: 6px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s;
            display: inline-block;
        }

        .btn-primary {
            background: #007bff;
            color: white;
            border: 2px solid #007bff;
        }

        .btn-primary:hover {
            background: #0069d9;
            border-color: #0062cc;
        }

        .btn-outline {
            background: transparent;
            color: #007bff;
            border: 2px solid #007bff;
        }

        .btn-outline:hover {
            background: #f8f9fa;
        }

        /* Footer */
        footer {
            background: #343a40;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .thank-you-card {
                padding: 30px 20px;
            }
            
            .btn-container {
                flex-direction: column;
                gap: 10px;
            }
            
            .btn {
                width: 100%;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
    <!-- Header - Matching your existing design -->
   
    <!-- Thank You Content -->
    <div class="thank-you-container">
        <div class="thank-you-card">
            <div class="checkmark-circle">
                <i class="fas fa-check checkmark"></i>
            </div>
            <h1>Thank You for Your Purchase!</h1>
            <p>Your order has been received and is being processed. We've sent a confirmation email with your order details.</p>
            
            
            
            <p>We'll notify you when your order ships. If you have any questions, please contact our support team.</p>
            
            <div class="btn-container">
                <a href="TransactionHistory" class="btn btn-primary">View Order Details</a>
                <a href="Home" class="btn btn-outline">Continue Shopping</a>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2025 Your Company Name. All rights reserved.</p>
    </footer>

    <script>
        // Simple animation on load
        document.addEventListener('DOMContentLoaded', function() {
            // You can add any JavaScript functionality here if needed
        });
    </script>
</body>
</html>