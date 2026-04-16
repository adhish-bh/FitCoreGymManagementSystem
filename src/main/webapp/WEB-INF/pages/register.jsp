<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - FitCore Gym</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/login.css">
</head>
<body>
    <div class="login-wrapper">

        <!-- LEFT SIDE -->
        <div class="image-section">
            <img src="${pageContext.request.contextPath}/images/FITCORE.png" class="hero-logo" alt="FitCore Logo">
        </div>

        <!-- RIGHT SIDE -->
        <div class="form-section">
            <div class="login-container">
                <h2>Register</h2>

                <% if(request.getAttribute("error") != null) { %>
                    <p class="error"><%= request.getAttribute("error") %></p>
                <% } %>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <input type="text" name="fullName" placeholder="Enter full name" required>
                    <input type="email" name="email" placeholder="Enter email" required>
                    <input type="text" name="phone" placeholder="Enter phone number" required>
                    <input type="password" name="password" placeholder="Enter password" required>

                    <select name="membershipType" required>
                        <option value="">Select membership type</option>
                        <option value="Standard">Standard</option>
                        <option value="Premium">Premium</option>
                    </select>

                    <button type="submit">Register</button>
                </form>

                <p>Already have an account? 
                    <a href="${pageContext.request.contextPath}/login">Login</a>
                </p>
            </div>
        </div>

    </div>
</body>
</html>