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
            <%
                List<Object[]> items = (List<Object[]>) request.getAttribute("items");
                Comment[] Comment = null;
                String[] orderDetailId = null;
                if (items != null) {
                    int i = 0;
                    Comment = new Comment[items.size()];
                    orderDetailId = new String[items.size()];
                    for (Object[] item : items) {
                        Comment[i] = (Comment) item[0]; // cast to Product
                        orderDetailId[i] = (String) item[1];   // cast to String
                        i++;
                    }
                }
                List<Object[]> object = (List<Object[]>) request.getAttribute("object");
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
                            OrderDetail detail = (OrderDetail) o[1];
                    %>
                    <div class="product-card">
                        <img src="getImage?name=<%= product.getProductId()%>" class="product-image" alt="Product">
                        <div>
                            <h6 class="mb-1"><%= product.getProductName()%></h6>
                        </div>
                        <div class="price-tag">RM<%= product.getUnitPrice()%></div>
                    </div>

                    <!-- Rating Form for each product -->
                    <% boolean hasComment = false;
                        for (int i = 0; i < orderDetailId.length; i++) {
                            if (detail.getOrderDetailId().equals(orderDetailId[i])) {
                                hasComment = true;
                                break;
                            }
                        }

                        if (!hasComment) {%>
                    <div class="rating-form mt-3 mb-4 p-3" style="background: #f8f9fa; border-radius: 8px;">
                        <form method="post" action="RatingServlet" class="row g-3 align-items-center">
                            <input type="hidden" name="productId" value="<%= product.getProductId()%>">

                            <div class="col-md-12">
                                <label class="form-label">Rate this product:</label>
                                <div class="rating-stars mb-2">
                                    <div class="btn-group" role="group">
                                        <% for (int i = 1; i <= 5; i++) {%>
                                        <input type="radio" class="btn-check" name="rating" id="rating<%= product.getProductId()%>-<%= i%>" value="<%= i%>" autocomplete="off">
                                        <label class="btn btn-outline-warning" for="rating<%= product.getProductId()%>-<%= i%>">
                                            <i class="fas fa-star"></i>
                                        </label>
                                        <% }%>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-12">
                                <label for="comment<%= product.getProductId()%>" class="form-label">Your review:</label>
                                <textarea class="form-control" id="comment<%= product.getProductId()%>" name="commentText" 
                                          rows="2" placeholder="Share your experience with this product..."></textarea>
                            </div>
                            <%
                                String currentUrl = request.getRequestURL().toString();
                                currentUrl = currentUrl.substring(0, currentUrl.length() - 4);
                                String queryString = request.getQueryString();
                                if (queryString != null) {
                                    currentUrl += "?" + queryString;
                                }
                            %>
                            <input type="hidden" name="productId" value="<%=product.getProductId()%>">
                            <input type="hidden" name="returnUrl" value="<%=currentUrl%>">
                            <input type="hidden" name="orderDetailId" value="<%=detail.getOrderDetailId()%>">
                            <div class="col-md-12 text-end">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-paper-plane me-1"></i> Submit Review
                                </button>
                            </div>
                        </form>
                    </div>
                    <%} else {
                        Comment existingComment = null;
                        for (int i = 0; i < orderDetailId.length; i++) {
                            if (detail.getOrderDetailId().equals(orderDetailId[i])) {
                                existingComment = Comment[i];
                                break;
                            }
                        }

                        if (existingComment != null) {
                    %>
                    <div class="review-section mt-3 mb-4 p-3" style="background: #f8f9fa; border-radius: 8px;">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="mb-0" style="color: var(--primary-blue);">
                                <i class="fas fa-comment me-2"></i>Your Review
                            </h5>
                            <a href="ProductComment?id=<%= product.getProductId()%>" class="btn btn-sm btn-outline-primary">See All Reviews</a>
                        </div>

                        <div class="review-card p-3" style="background: white; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);">
                            <div class="stars mb-2" style="color: #ffc107;">
                                <% for (int i = 0; i < existingComment.getRating(); i++) { %>
                                <i class="fas fa-star"></i>
                                <% } %>
                                <% for (int i = existingComment.getRating(); i < 5; i++) { %>
                                <i class="far fa-star"></i>
                                <% }%>
                            </div>
                            <p class="mb-2"><strong>Your Rating:</strong> <%= existingComment.getRating()%>/5</p>
                            <p class="mb-1"><strong>Your Comment:</strong></p>
                            <p class="mb-0"><%= existingComment.getCommentText()%></p>
                        </div>
                    </div>
                    <% }

                        }%>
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
                <div>
                    <button onclick="window.location.href='TransactionHistory'" class="btn btn-outline-primary">
                        <i class="fas fa-arrow-left me-2"></i>Back to Orders
                    </button>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                        document.addEventListener('DOMContentLoaded', function () {
                            // Get all rating forms on the page
                            const ratingForms = document.querySelectorAll('form[action="RatingServlet"]');

                            // Add validation to each form
                            ratingForms.forEach(form => {
                                // Create error message elements
                                const ratingError = document.createElement('div');
                                ratingError.className = 'text-danger mb-2';
                                ratingError.style.display = 'none';

                                const commentError = document.createElement('div');
                                commentError.className = 'text-danger mb-2';
                                commentError.style.display = 'none';

                                // Insert error messages into the form
                                const ratingContainer = form.querySelector('.rating-stars');
                                ratingContainer.parentNode.insertBefore(ratingError, ratingContainer.nextSibling);

                                const commentContainer = form.querySelector('textarea[name="commentText"]');
                                commentContainer.parentNode.insertBefore(commentError, commentContainer.nextSibling);

                                form.addEventListener('submit', function (e) {
                                    let isValid = true;

                                    // Validate rating
                                    const ratingInputs = form.querySelectorAll('input[name="rating"]:checked');
                                    if (ratingInputs.length === 0) {
                                        ratingError.textContent = 'Please select a star rating';
                                        ratingError.style.display = 'block';
                                        isValid = false;
                                    } else {
                                        ratingError.style.display = 'none';
                                    }

                                    // Validate comment
                                    const commentText = form.querySelector('textarea[name="commentText"]').value.trim();
                                    if (commentText === '') {
                                        commentError.textContent = 'Please write a comment';
                                        commentError.style.display = 'block';
                                        isValid = false;
                                    } else {
                                        commentError.style.display = 'none';
                                    }

                                    if (!isValid) {
                                        e.preventDefault();
                                        // Scroll to the first error
                                        const firstError = form.querySelector('.text-danger[style="display: block;"]');
                                        if (firstError) {
                                            firstError.scrollIntoView({behavior: 'smooth', block: 'center'});
                                        }
                                    }
                                });

                                // Clear errors when user starts typing/selecting
                                form.querySelector('textarea[name="commentText"]').addEventListener('input', function () {
                                    commentError.style.display = 'none';
                                });

                                form.querySelectorAll('input[name="rating"]').forEach(input => {
                                    input.addEventListener('change', function () {
                                        ratingError.style.display = 'none';
                                    });
                                });
                            });
                        });
        </script>
    </body>
</html>