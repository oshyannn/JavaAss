<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>User Registration</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', sans-serif;
            }

            body {
                background: url('Image/bg1.png') no-repeat center center fixed;
                background-size: 100%;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                animation: fadeInBody 1s ease-in;
            }

            @keyframes fadeInBody {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }

            .register-container {
                background: rgba(255, 255, 255, 0.3);
                backdrop-filter: blur(8px);
                padding: 40px 30px;
                border-radius: 10px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
                width: 100%;
                max-width: 400px;
                animation: slideUp 1s ease forwards;
                opacity: 0;
                margin-right: 40%;
            }

            @keyframes slideUp {
                from {
                    transform: translateY(40px);
                    opacity: 0;
                }
                to {
                    transform: translateY(0);
                    opacity: 1;
                }
            }

            .logo-container {
                text-align: center;
                margin-bottom: 1%;
            }

            .logo-container img {
                max-width: 45%;
                height: auto;
                animation: fadeInLogo 1.2s ease-in;
            }

            @keyframes fadeInLogo {
                from {
                    opacity: 0;
                    transform: scale(0.9);
                }
                to {
                    opacity: 1;
                    transform: scale(1);
                }
            }

            .icon-container {
                text-align: center;
                margin-bottom: 10px;
                animation: fadeInUserIcon 1.3s ease-in;
            }

            .icon-container i {
                font-size: 180%;
                color: #007BFF;
            }

            @keyframes fadeInUserIcon {
                from {
                    opacity: 0;
                    transform: scale(0.8);
                }
                to {
                    opacity: 1;
                    transform: scale(1);
                }
            }

            h2 {
                text-align: center;
                margin-bottom: 25px;
                color: #333;
                animation: fadeInText 1.4s ease-in;
                font-size: 20px;
            }

            @keyframes fadeInText {
                from {
                    opacity: 0;
                }
                to {
                    opacity: 1;
                }
            }

            form {
                display: flex;
                flex-direction: column;
                animation: fadeInForm 1.6s ease-in;
            }

            @keyframes fadeInForm {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .input-group {
                position: relative;
                margin-bottom: 3%;
            }

            .input-group i {
                position: absolute;
                top: 50%;
                transform: translateY(-50%);
                color: #aaa;
            }

            .input-group input {
                padding: 10px 35px 10px 35px;
                width: 100%;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }

            .input-group input:focus {
                border: 1px solid #28a745;
                outline: none;
            }

            .input-group .fas.fa-user,
            .input-group .fas.fa-envelope,
            .input-group .fas.fa-lock:not(.toggle-password) {
                left: 10px;
            }

            .input-group .toggle-password {
                right: 10px;
                cursor: pointer;
                position: absolute;
            }

            input[type="submit"] {
                padding: 12px;
                background-color: #007BFF;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 16px;
                font-weight: bold;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }

            input[type="submit"]:hover {
                background-color: #0056b3;
                transform: scale(1.03);
            }

            .error {
                display: none;
                color: red;
                margin-bottom: 15px;
                font-size: 14px;
                text-align: center;
            }

            .login-link {
                margin-top: 20px;
                text-align: center;
                font-size: 14px;
                animation: fadeInText 2s ease-in;
            }

            .login-link a {
                text-decoration: underline;
                color: #007BFF;
            }

            .login-link a:hover {
                color: #0056b3;
            }

            #passwordFeedback,
            #matchFeedback {
                font-size: 13px;
                margin-bottom: 10px;
                text-align: center;
            }
            .register-error {
                margin-top: 15px;
                margin-right: 10px;
                text-align: center;
                color: #dc3545;
                font-size: 14px;
                font-weight: 500;
                background-color: rgba(255, 0, 0, 0.05);
                padding: 10px;
                border-radius: 6px;
                border: 1px solid rgba(255, 0, 0, 0.3);
                animation: fadeInError 0.6s ease-in;
            }

            @keyframes fadeInError {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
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
            Boolean failed = (Boolean) request.getAttribute("Failed");
        %>

        <div class="register-container">
            <a href="Home" style="color: #2196F3; text-decoration: none; font-size: 20px; font-weight: bold;">Back</a>
            <%    if (failed != null && failed) {
            %>
            <div class="register-error">
                ❌ Try to register again. Email Already Used.
            </div>
            <%
                }
            %>
            <div class="logo-container">
                <img src="Image/OKLOGOO.png" alt="OK Logo">
            </div>

            <div class="icon-container">
                <i class="fas fa-user-plus"></i>
            </div>

            <h2>Sign Up Account</h2>

            <form action="SignUp" method="POST">
                <div class="input-group" style="display: flex; gap: 10px;">
                    <div style="position: relative; flex: 1;">
                        <i class="fas fa-user" style="position: absolute; top: 50%; left: 10px; transform: translateY(-50%); color: #aaa;"></i>
                        <input type="text" name="firstname" placeholder="First Name" required style="padding-left: 35px; width: 100%;">
                    </div>

                    <div style="position: relative; flex: 1;">
                        <i class="fas fa-user" style="position: absolute; top: 50%; left: 10px; transform: translateY(-50%); color: #aaa;"></i>
                        <input type="text" name="lastname" placeholder="Last Name" required style="padding-left: 35px; width: 100%;">
                    </div>
                </div>

                <div class="input-group">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" placeholder="Email Address" required>
                </div>

                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password" placeholder="Password" required id="password">
                    <i class="fas fa-eye toggle-password" data-toggle="password"></i>
                </div>

                <div class="input-group">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="confirm_password" placeholder="Confirm Password" required id="confirm_password">
                    <i class="fas fa-eye toggle-password" data-toggle="confirm_password"></i>
                </div>

                <div id="passwordFeedback" style="display: none;"></div>
                <div id="matchFeedback" style="display: none;"></div>

                <input type="submit" value="REGISTER">
            </form>

            <div class="error" id="errorMsg">
                ❌ Please fill in all fields correctly.
            </div>

            <div class="login-link">
                Already have an account? 
                <a href="Login.jsp">Login here</a>
            </div>
        </div>


        <script>
            const form = document.querySelector("form");
            const passwordInput = document.getElementById("password");
            const confirmPasswordInput = document.getElementById("confirm_password");
            const errorMsg = document.getElementById("errorMsg");
            const passwordFeedback = document.getElementById("passwordFeedback");
            const matchFeedback = document.getElementById("matchFeedback");

            function validatePassword(password) {
                // New flexible password rule
                return password.length >= 8 &&
                        /[a-z]/.test(password) &&
                        /[A-Z]/.test(password) &&
                        /\d/.test(password) &&
                        /[^A-Za-z0-9]/.test(password); // at least one symbol
            }

            passwordInput.addEventListener("input", () => {
                const password = passwordInput.value.trim();
                if (password === "") {
                    passwordFeedback.style.display = "none";
                    return;
                }

                if (validatePassword(password)) {
                    passwordFeedback.style.display = "block";
                    passwordFeedback.style.color = "green";
                    passwordFeedback.textContent = "✅ Strong password!";
                } else {
                    passwordFeedback.style.display = "block";
                    passwordFeedback.style.color = "red";
                    passwordFeedback.textContent = "❌ Must be 8+ characters, include uppercase, lowercase, number & symbol.";
                }
            });

            confirmPasswordInput.addEventListener("input", () => {
                const password = passwordInput.value.trim();
                const confirmPassword = confirmPasswordInput.value.trim();

                if (confirmPassword === "") {
                    matchFeedback.style.display = "none";
                    return;
                }

                if (password === confirmPassword) {
                    matchFeedback.style.display = "block";
                    matchFeedback.style.color = "green";
                    matchFeedback.textContent = "✅ Passwords match!";
                } else {
                    matchFeedback.style.display = "block";
                    matchFeedback.style.color = "red";
                    matchFeedback.textContent = "❌ Passwords do not match.";
                }
            });

            form.addEventListener("submit", function (e) {
                const password = passwordInput.value.trim();
                const confirmPassword = confirmPasswordInput.value.trim();

                if (!validatePassword(password)) {
                    e.preventDefault();
                    return;
                }

                if (password !== confirmPassword) {
                    e.preventDefault();
                    return;
                }

                errorMsg.style.display = "none";
            });


            // Fix for eye icon toggle
            document.querySelectorAll('.toggle-password').forEach(icon => {
                icon.addEventListener('click', function () {
                    const targetId = this.getAttribute('data-toggle');
                    const input = document.getElementById(targetId);
                    const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
                    input.setAttribute('type', type);
                    this.classList.toggle('fa-eye');
                    this.classList.toggle('fa-eye-slash');
                });
            });
        </script>

    </body>
</html>