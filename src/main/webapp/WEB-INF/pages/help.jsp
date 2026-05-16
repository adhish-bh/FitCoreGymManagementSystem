<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Help Center</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="info-page">

<jsp:include page="header.jsp" />

<main class="info-wrapper">
    <section class="info-container">
        <p class="info-tag">HELP CENTER</p>
        <h1>Common Help and Troubleshooting</h1>

        <p>
            This page provides basic support information for using and maintaining the FitCore Gym
            Management System during development and testing.
        </p>

        <h2>Login Issues</h2>

        <p>
            If login fails, check that the email and password exist in the users table. Also confirm
            that the role value is correctly stored as either admin or user.
        </p>

        <h2>Database Issues</h2>

        <p>
            If records do not load, ensure that MySQL is running and that the database name in
            DbConfig matches the database created in phpMyAdmin.
        </p>

        <h2>Page Not Found Errors</h2>

        <p>
            HTTP 404 errors usually occur when the servlet URL pattern does not match the link used
            in the JSP page. Checking servlet annotations and navigation links normally fixes this issue.
        </p>

        <h2>CSS Issues</h2>

        <p>
            If the design does not update, add a version number to the CSS link such as
            dashboard.css?v=21 or use a hard refresh in the browser.
        </p>
    </section>
</main>

<jsp:include page="footer.jsp" />

</body>
</html>