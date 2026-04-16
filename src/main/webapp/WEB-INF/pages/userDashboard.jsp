<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">

        <section class="hero-section">
            <div class="hero-content">
                <p class="hero-tag">FITCORE MEMBER AREA</p>
                <h1>Welcome, <%= request.getAttribute("fullName") %></h1>
                <p class="hero-description">
                    Explore gym facilities, check equipment availability, and stay updated with the latest FitCore merchandise and services.
                </p>
                <div class="hero-actions">
                    <a href="${pageContext.request.contextPath}/user/facilities" class="hero-btn primary-btn">Explore Facilities</a>
                    <a href="${pageContext.request.contextPath}/user/merchandise" class="hero-btn secondary-btn">View Merchandise</a>
                </div>
            </div>

            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/FITCORE.png" alt="FitCore Logo">
            </div>
        </section>

        <section class="stats-section">
           <div class="stat-card">
    <h3>Membership Type</h3>
    <p><%= request.getAttribute("membershipType") %></p>
</div>

<div class="stat-card">
    <h3>Account Status</h3>
    <p><%= request.getAttribute("accountStatus") %></p>
</div>

<div class="stat-card">
    <h3>Facilities</h3>
    <p><%= request.getAttribute("totalFacilities") %></p>
</div>

<div class="stat-card">
    <h3>Equipment</h3>
    <p><%= request.getAttribute("totalEquipment") %></p>
</div>

<div class="stat-card">
    <h3>Merchandise</h3>
    <p><%= request.getAttribute("totalMerchandise") %></p>
</div>
        </section>

        <section class="about-system-section">
            <div class="section-heading">
                <p class="section-tag">ABOUT YOUR DASHBOARD</p>
                <h2>Your member space at FitCore</h2>
            </div>
            <p class="section-description">
                The FitCore member dashboard gives you a simple way to explore available gym facilities, check equipment resources,
                and discover fitness merchandise. It is designed to help members stay informed and connected with the gym environment.
            </p>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">QUICK ACCESS</p>
                <h2>Explore your FitCore services</h2>
            </div>

            <div class="module-grid">
                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="Facilities">
                    <div class="module-card-content">
                        <h3>Facilities</h3>
                        <p>Explore workout spaces, rooms, and training areas available for members.</p>
                        <a href="${pageContext.request.contextPath}/user/facilities">Open Section</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment">
                    <div class="module-card-content">
                        <h3>Equipment</h3>
                        <p>Browse equipment categories and view what is available inside the gym.</p>
                        <a href="${pageContext.request.contextPath}/user/equipment">Open Section</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise">
                    <div class="module-card-content">
                        <h3>Merchandise</h3>
                        <p>Check gym accessories, apparel, and other products offered by FitCore.</p>
                        <a href="${pageContext.request.contextPath}/user/merchandise">Open Section</a>
                    </div>
                </div>
            </div>
        </section>

        <section class="admin-note-section">
            <div class="section-heading">
                <p class="section-tag">FITCORE MEMBER NOTE</p>
                <h2>Stay strong, stay consistent</h2>
            </div>
            <div class="admin-note-box">
                <p>
                    Welcome to your FitCore dashboard. Use this area to stay updated with gym services, equipment, and available merchandise.
                    Your membership gives you access to a fitness space built for focus, discipline, and progress.
                </p>
            </div>
        </section>

    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>