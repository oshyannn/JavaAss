<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List, com.sporty.model.*, com.sporty.dao.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Details</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary-blue: #2C7FBE;
                --accent-blue: #e3f2fd;
                --status-green: #00c853;
                --warning-yellow: #fff3cd;
            }

            body {
                background: #f8f9fa;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            .order-section {
                max-width: 800px;
                margin: 2rem auto;
                padding: 0 15px;
            }

            .order-card {
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 24px rgba(0,0,0,0.06);
                margin-bottom: 2rem;
                padding: 2rem;
                transition: transform 0.3s ease;
            }

            .order-card:hover {
                transform: translateY(-3px);
            }

            .status-header {
                background: var(--accent-blue);
                border-radius: 12px 12px 0 0;
                padding: 1.5rem;
                margin: -2rem -2rem 2rem -2rem;
            }

            .delivery-status {
                color: var(--status-green);
                font-weight: 600;
                font-size: 1.1rem;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .info-card {
                border: 1px solid #e3e9f4;
                border-radius: 10px;
                padding: 1.5rem;
                margin-bottom: 1.5rem;
                position: relative;
            }

            .info-card::before {
                content: '';
                position: absolute;
                left: 0;
                top: 0;
                width: 4px;
                height: 100%;
                background: var(--primary-blue);
                border-radius: 10px 0 0 10px;
            }

            .section-title {
                color: var(--primary-blue);
                font-weight: 600;
                margin-bottom: 1.2rem;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .tracking-number {
                background: var(--accent-blue);
                padding: 8px 16px;
                border-radius: 20px;
                font-weight: 500;
            }

            .product-card {
                display: flex;
                gap: 1.5rem;
                align-items: center;
                padding: 1rem;
                border-bottom: 1px solid #eee;
            }

            .product-image {
                width: 80px;
                height: 80px;
                object-fit: contain;
                border-radius: 8px;
                padding: 8px;
                background: #f8f9fa;
            }

            .price-tag {
                font-weight: 600;
                color: var(--primary-blue);
                margin-left: auto;
            }

            .support-card {
                background: var(--warning-yellow);
                border-radius: 10px;
                padding: 1.5rem;
                margin-top: 2rem;
            }

            .timeline {
                position: relative;
                padding-left: 20px;
                margin: 1.5rem 0;
            }

            .timeline::before {
                content: '';
                position: absolute;
                left: 5px;
                top: 0;
                height: 100%;
                width: 2px;
                background: #ddd;
            }

            .timeline-item {
                position: relative;
                padding-left: 30px;
                margin-bottom: 2rem;
            }

            .timeline-item::before {
                content: '';
                position: absolute;
                left: -4px;
                top: 4px;
                width: 14px;
                height: 14px;
                background: var(--primary-blue);
                border-radius: 50%;
                border: 3px solid white;
                box-shadow: 0 0 0 2px var(--primary-blue);
            }
            .status-label {
                color: #6c757d; /* Muted gray for labels */
                font-weight: 500;
            }

            .estimated-arrival {
                color: var(--primary-blue); /* Blue for dates */
                font-weight: 600;
            }

            .delivery-status-value {
                color: var(--status-green); /* Green for status values */
                font-weight: 600;
                padding: 4px 8px;
                border-radius: 6px;
                background: rgba(0, 200, 83, 0.1); /* Light green background */
            }

            .delivery-status-icon {
                color: var(--primary-blue); /* Blue for icons */
            }
        </style>
    </head>
    <body>
        <div class="order-section">
            <% List<Object[]> object = (List<Object[]>) request.getAttribute("object");
                Orders order = null;
                Address address = null;
                Delivery delivery = null;
                if (object != null) {
                    Object[] firstRow = object.get(0);
                    order = (Orders) firstRow[0];
                    delivery = (Delivery) firstRow[3];
                    address = (Address) firstRow[4];
                }
            %>

            <!-- Status Card -->
            <div class="order-card">
                <!-- In the <style> section add these new rules -->
                <style>
                    .status-label {
                        color: #6c757d; /* Muted gray for labels */
                        font-weight: 500;
                    }

                    .estimated-arrival {
                        color: var(--primary-blue); /* Blue for dates */
                        font-weight: 600;
                    }

                    .delivery-status-value {
                        color: var(--status-green); /* Green for status values */
                        font-weight: 600;
                        padding: 4px 8px;
                        border-radius: 6px;
                        background: rgba(0, 200, 83, 0.1); /* Light green background */
                    }

                    .delivery-status-icon {
                        color: var(--primary-blue); /* Blue for icons */
                    }
                </style>

                <!-- Modified Status Header Section -->
                <div class="status-header">
                    <h3 class="mb-3">Order #<%= order.getOrderId()%></h3>
                    <div class="delivery-status">
                        <div class="d-flex gap-4 align-items-center">
                            <div>
                                <span class="status-label"><i class="fas fa-calendar-day delivery-status-icon"></i> Delivered on</span>
                                <span class="estimated-arrival"><%= delivery.getEstimatedArrival()%></span>
                            </div>
                            <div>
                                <span class="status-label"><i class="fas fa-truck delivery-status-icon"></i> Delivery Status</span>
                                <span class="delivery-status-value"><%=delivery.getDeliveryStatus()%></span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Shipping Information -->
                <div class="info-card">
                    <h5 class="section-title">
                        <i class="fas fa-shipping-fast"></i>
                        Tracking Number
                    </h5>
                    <div class="tracking-number">
                        Code: <%= delivery.getTrackingNumber()%>
                    </div>
                
                </div>

                <!-- Delivery Information -->
                <!-- Delivery Information -->
                <div class="info-card">
                    <h5 class="section-title">
                        <i class="fas fa-map-marker-alt"></i>
                        Delivery Address
                    </h5>
                    <div class="row">
                        <div class="col-md-6 pe-3">
                            <div class="mb-3">
                                <h6>Recipient Name : <%= delivery.getRecipientName()%></h6><br>
                                <p class="mb-1"> Phone Number : 
                                    <i class="fas fa-phone"></i>
                                    <%= address.getPhoneNumber()%>
                                </p>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="text-muted">  
                                <p class="mb-1">Address : <%= address.getStreet()%></p>
                                <p class="mb-0">
                                    <%= address.getCity()%>, 
                                    <%= address.getState()%>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Product Details -->

                <div class="info-card">
                    <h5 class="section-title">
                        <i class="fas fa-box-open"></i>
                        Product Details
                    </h5>
                    <% for (Object[] o : object) {
                            Product product = (Product) o[2];
                    %>
                    <div class="product-card">
                        <img src="getImage?name=<%= product.getProductId()%>" class="product-image" alt="Product">
                        <div>
                            <h6 class="mb-1"><%= product.getProductName()%></h6>

                        </div>
                        <div class="price-tag">RM<%= product.getUnitPrice()%></div>
                    </div>
                    <%}%>
                </div>
                
                <!-- Order Summary -->
                <div class="info-card">
                    <h5 class="section-title">
                        <i class="fas fa-receipt"></i>
                        Payment Summary
                    </h5>
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <p class="mb-1">Subtotal</p>
                            <p class="mb-1">Shipping</p>
                            <p class="mb-0 fw-bold">Total</p>
                        </div>
                        <div class="text-end">
                            <p class="mb-0 fw-bold">RM<%= order.getTotalAmount()%></p>
                        </div>
                    </div>
                </div>

                <!-- Buttons Section -->
                <div class="mt-4 d-flex justify-content-between align-items-center">
                    <!-- Back Button (Left) -->
                    <div>
                        <button onclick="history.back()" class="btn btn-outline-primary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Orders
                        </button>
                    </div>

                    <!-- Order Received Button (Right) -->
                    <% if ("Delivered".equals(delivery.getDeliveryStatus())) {%>
                    <form action="OrderReceivedServlet" method="get">
                        <input type="hidden" name="deliveryId" value="<%= delivery.getDeliveryId()%>">
                        <input type="hidden" name="newStatus" value="Completed">
                        <button type="submit" class="btn btn-outline-primary">
                            <i class="fas fa-check-circle me-2"></i> Order Received
                        </button>
                    </form>
                    <% } else { %>
                    <button class="btn btn-outline-secondary" disabled>
                        <i class="fas fa-check-circle me-2"></i> Order Received
                    </button>
                    <% }%>
                </div>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>