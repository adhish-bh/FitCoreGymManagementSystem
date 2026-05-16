<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Getting Started</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="info-page">

<jsp:include page="header.jsp" />

<main class="info-wrapper">
    <section class="info-container">
        <p class="info-tag">GETTING STARTED</p>
        <h1>Start Using FitCore</h1>

        <p>
            FitCore is designed to be simple for both administrators and users. To begin using the
            system, the user must access the application through the browser and log in using valid
            account credentials.
        </p>

        <h2>For Administrators</h2>

        <ol>
            <li>Start Apache Tomcat and MySQL from the development environment.</li>
            <li>Open the FitCore application in the browser.</li>
            <li>Log in using the admin email and password.</li>
            <li>Use the admin dashboard to access users, staff, facilities, equipment, and merchandise.</li>
            <li>Add, update, or delete records using the management pages.</li>
        </ol>

        <h2>For Users</h2>

        <ol>
            <li>Register an account from the registration page.</li>
            <li>Log in using email and password.</li>
            <li>Access the user dashboard to view membership and system information.</li>
        </ol>

        <p>
            If data does not appear correctly, the database connection, server status, and browser
            cache should be checked.
        </p>
    </section>
</main>

<jsp:include page="footer.jsp" />

</body>
</html>