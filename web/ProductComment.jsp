<%-- 
    Document   : ProductComment
    Created on : Apr 15, 2025, 3:22:40 AM
    Author     : LENOVO IDEAPAD
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.sporty.model.*"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>All Product Reviews</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f4f4f4;
                margin: 0;
                padding: 0;
            }

            .comment-section {
                max-width: 900px;
                margin: 40px auto;
                background-color: #fff;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            }

            .comment-section h2 {
                text-align: center;
                margin-bottom: 20px;
                color: #333;
            }

            .filter-bar {
                display: flex;
                gap: 10px;
                flex-wrap: wrap;
                justify-content: center;
                margin-bottom: 30px;
            }

            .filter-bar button {
                border: 1px solid #ccc;
                background-color: #fff;
                padding: 8px 14px;
                border-radius: 20px;
                cursor: pointer;
                transition: 0.2s;
            }

            .filter-bar button:hover,
            .filter-bar button.active {
                background-color: #ff5722;
                color: #fff;
                border-color: #ff5722;
            }

            .review {
                border-bottom: 1px solid #eee;
                padding: 15px 0;
            }

            .review:last-child {
                border-bottom: none;
            }

            .stars {
                color: #f5c518;
                font-size: 16px;
                margin-bottom: 5px;
            }

            .user {
                font-weight: bold;
                margin: 0;
                color: #222;
            }

            .text {
                color: #555;
                margin-top: 4px;
            }

            .back-button {
                text-align: center;
                margin-top: 40px;
            }

            .back-button a {
                text-decoration: none;
                background-color: #007bff;
                color: #fff;
                padding: 10px 20px;
                border-radius: 5px;
                transition: background-color 0.2s ease-in-out;
            }

            .back-button a:hover {
                background-color: #0056b3;
            }
            .reply {
                margin-top: 12px;
                padding: 10px;
                background-color: #f9f9f9;
                border-left: 3px solid #f60;
                border-radius: 5px;
            }

            .reply .label {
                font-weight: bold;
                color: #333;
                margin-bottom: 5px;
                display: block;
            }
            .reply-form {
                display: flex;
                flex-direction: column;
                margin-top: 10px;
                animation: fadeInReply 0.5s ease;
            }

            .reply-input {
                padding: 10px;
                border-radius: 6px;
                border: 1px solid #ccc;
                font-size: 14px;
                margin-bottom: 8px;
                width: 100%;
                transition: border-color 0.3s ease;
            }

            .reply-input:focus {
                border-color: #28a745;
                outline: none;
            }

            .reply-btn {
                align-self: flex-start;
                padding: 8px 16px;
                background-color: #007BFF;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-weight: 500;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }

            .reply-btn:hover {
                background-color: #0056b3;
                transform: scale(1.03);
            }

            @keyframes fadeInReply {
                from {
                    opacity: 0;
                    transform: translateY(-5px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

        </style>
    </head>
    <body>
        <%
            User user = (User) session.getAttribute("user");
            
            List<Comment> commentList = (List<Comment>) request.getAttribute("commentList");
            List<Integer> totalRating = (List<Integer>) request.getAttribute("totalRating");
            String selectedRating = request.getParameter("rating");
            String role = user.getRole();
            if (selectedRating == null) {
                selectedRating = ""; // Default to "All"
            }%>
            
        <div class="comment-section">
            <a href="ProductDetail?id=<%=request.getParameter("id")%>"><button>Back</button></a>
            <h2>Product Reviews</h2>
            <div class="filter-bar">
                <button data-rating="" style="<%= selectedRating.equals("") ? "background-color:#f60; color:white;" : ""%>">All - <%=totalRating.get(0)%></button>
                <button data-rating="5" style="<%= selectedRating.equals("5") ? "background-color:#f60; color:white;" : ""%>">5 Stars - <%=totalRating.get(1)%></button>
                <button data-rating="4" style="<%= selectedRating.equals("4") ? "background-color:#f60; color:white;" : ""%>">4 Stars - <%=totalRating.get(2)%></button>
                <button data-rating="3" style="<%= selectedRating.equals("3") ? "background-color:#f60; color:white;" : ""%>">3 Stars - <%=totalRating.get(3)%></button>
                <button data-rating="2" style="<%= selectedRating.equals("2") ? "background-color:#f60; color:white;" : ""%>">2 Stars - <%=totalRating.get(4)%></button>
                <button data-rating="1" style="<%= selectedRating.equals("1") ? "background-color:#f60; color:white;" : ""%>">1 Star - <%=totalRating.get(5)%></button>
            </div>


            <%
                if (!commentList.isEmpty() && commentList != null) {
                    for (Comment c : commentList) {
                        int rate = c.getRating();
            %>
            <div class="review">
                <div class="stars"><%for (int i = 0; i < rate; i++) {%>⭐<%}%></div>
                <p class="user"><%=c.getUserId()%></p>
                <p class="text"><%=c.getCommentText()%></p>
                <%if (c.getStaffReply() != null) {%>
                <div class="reply">
                    <span class="label">Reply from staff:</span>
                    <p><%=c.getStaffReply()%></p>
                </div>
                <%} else {
                    String currentUrl = request.getRequestURL().toString();
                    currentUrl = currentUrl.substring(0, currentUrl.length() - 4);
                    String queryString = request.getQueryString();
                    if (queryString != null) {
                        currentUrl += "?" + queryString;
                    }
                %>
                <form action="ProductCommentReply" method="post" class="reply-form">
                    <input type="hidden" name="commentId" value="<%=c.getCommentId()%>">
                    <input type="hidden" name="returnUrl" value="<%=currentUrl%>">
                    <input type="text" name="staffReply" placeholder="Write a reply..." class="reply-input" required>
                    <button type="submit" class="reply-btn">Reply</button>
                </form>

                <%}%>
            </div>
            <%}
            } else {

                if (role != "Member" || role != null) {%>
            <div class="review">
                <h4 class="text">No Review</h4>
            </div>
            <%
                    }

                }%>
    </body>
    <script>
        const buttons = document.querySelectorAll('.filter-bar button');

        buttons.forEach(button => {
            button.addEventListener('click', () => {
                const rating = button.getAttribute('data-rating');

                const url = new URL(window.location.href);
                const params = url.searchParams;

                if (rating === "") {
                    // If "All" is clicked, remove the rating filter
                    params.delete("rating");
                } else {
                    params.set("rating", rating);
                }

                // Navigate to the updated URL
                window.location.href = url.toString();
            });
        });
    </script>
</html>
