<%@ page import="com.fitcore.model.UserModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    UserModel loggedUser = null;

    if (session.getAttribute("user") != null) {
        loggedUser = (UserModel) session.getAttribute("user");
    } else if (session.getAttribute("loggedUser") != null) {
        loggedUser = (UserModel) session.getAttribute("loggedUser");
    }

    String name = "Member";
    String membership = "Standard";
    String status = "active";

    if (loggedUser != null) {
        name = loggedUser.getFullName();
        membership = loggedUser.getMembershipType();
        status = loggedUser.getStatus();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="dashboard-hero-grid user-hero">
        <div class="dashboard-hero-content">
            <p class="hero-tag">FITCORE MEMBER AREA</p>
            <h1>Welcome, <%= name %></h1>
            <p>
                View your membership status, explore gym facilities, and stay updated with
                FitCore equipment and merchandise.
            </p>
        </div>

        <div class="dashboard-hero-image">
            <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="FitCore Facilities">
            <div class="hero-image-overlay">
                <h2>Your Fitness Space</h2>
                <p>Stronger every session.</p>
            </div>
        </div>
    </section>

    <section class="dashboard-card-grid user-card-grid">
        <div class="stat-card">
            <span>Membership Type</span>
            <h2><%= membership %></h2>
            <p>Your current plan</p>
        </div>

        <div class="stat-card">
            <span>Account Status</span>
            <h2><%= status %></h2>
            <p>Membership activity</p>
        </div>

        <div class="stat-card">
            <span>Facilities</span>
            <h2>Explore</h2>
            <p>View available gym spaces</p>
        </div>

        <div class="stat-card">
            <span>Merchandise</span>
            <h2>Shop</h2>
            <p>Check FitCore items</p>
        </div>
    </section>

    <section class="visual-dashboard-grid">
        <div class="visual-card large-visual-card">
            <p class="section-tag">MEMBER GUIDE</p>
            <h2>Your FitCore Journey</h2>

            <div class="timeline-list">
                <div>
                    <strong>1</strong>
                    <p>Check your membership type and account status.</p>
                </div>

                <div>
                    <strong>2</strong>
                    <p>Explore available facilities and gym equipment.</p>
                </div>

                <div>
                    <strong>3</strong>
                    <p>Stay updated with merchandise and services.</p>
                </div>
            </div>
        </div>

        <div class="visual-card">
            <p class="section-tag">PROFILE SUMMARY</p>
            <h2>Member Details</h2>

            <div class="profile-summary">
                <p><strong>Name:</strong> <%= name %></p>
                <p><strong>Membership:</strong> <%= membership %></p>
                <p><strong>Status:</strong> <%= status %></p>
            </div>
        </div>
    </section>

</main>

<jsp:include page="footer.jsp" />

</body>
</html>