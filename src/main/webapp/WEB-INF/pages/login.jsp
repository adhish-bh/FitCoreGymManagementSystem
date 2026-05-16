<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - FitCore Gym</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/login.css">
</head>
<body>
    <div class="login-wrapper">

        <!-- LEFT IMAGE SIDE -->
        <div class="image-section">
                    <img src="${pageContext.request.contextPath}/images/FITCORE.png" class="hero-logo">
            
        </div>

        <!-- RIGHT FORM SIDE -->
        <div class="form-section">
            <div class="login-container">
                <h2>Login</h2>

                <% if(request.getAttribute("error") != null) { %>
                    <p class="error"><%= request.getAttribute("error") %></p>
                <% } %>

                <% if(request.getAttribute("success") != null) { %>
                    <p class="success"><%= request.getAttribute("success") %></p>
                <% } %>

                <form action="${pageContext.request.contextPath}/login" method="post">
<input type="email" name="email" placeholder="Enter email"
       value="<%= request.getAttribute("emailValue") != null ? request.getAttribute("emailValue") : "" %>"
       required>                    
       <input type="password" name="password" placeholder="Enter password" required>
                    <button type="submit">Login</button>
                </form>

                <p>Don't have an account?
                    <a href="${pageContext.request.contextPath}/register">Register</a>
                </p>
            </div>
        </div>

    </div>
</body>
</html>