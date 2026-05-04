<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=21">
</head>

<body class="info-page">

<jsp:include page="header.jsp" />

<main class="info-wrapper">
    <section class="info-container">
        <p class="info-tag">ABOUT FITCORE</p>
        <h1>Built for Stronger Gym Management</h1>

        <p>
            FitCore is a web-based gym management system developed to support the daily operations
            of a modern fitness center. The system helps administrators manage users, staff,
            facilities, equipment, and merchandise from one organized platform.
        </p>

        <p>
            The purpose of FitCore is to reduce manual work and improve the accuracy of gym records.
            Instead of depending on paper files or scattered spreadsheets, the system stores
            important data inside a MySQL database and displays it through a clean web interface.
        </p>

        <p>
            FitCore uses Java Servlets, JSP, JDBC, MySQL, HTML, and CSS. The system follows the
            Model-View-Controller architecture so that the interface, logic, and database operations
            remain separated and easier to maintain.
        </p>

        <div class="info-card-grid">
            <div class="info-card">
                <h3>Admin Control</h3>
                <p>Administrators can manage users, staff, facilities, equipment, and merchandise records.</p>
            </div>

            <div class="info-card">
                <h3>Member Focus</h3>
                <p>Users can access a dedicated dashboard with membership and system information.</p>
            </div>
        </div>
    </section>
</main>

<jsp:include page="footer.jsp" />

</body>
</html>