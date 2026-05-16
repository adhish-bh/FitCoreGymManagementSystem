<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About the System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="info-page">

<jsp:include page="header.jsp" />

<main class="info-wrapper">
    <section class="info-container">
        <p class="info-tag">ABOUT THE SYSTEM</p>
        <h1>How FitCore Works</h1>

        <p>
            The FitCore Gym Management System is developed using a layered web application structure.
            It uses JSP pages for the user interface, Servlets for request handling, service classes
            for database operations, and model classes to represent system data.
        </p>

        <p>
            The system follows the MVC architecture. The view layer contains JSP pages, the controller
            layer contains Servlets, and the model/service layer manages data and database interaction.
            This structure makes the project more organized and easier to improve in the future.
        </p>

        <h2>Main Modules</h2>

        <p>
            FitCore includes modules for user management, staff management, facility management,
            equipment management, and merchandise management. These modules allow administrators
            to perform important CRUD operations and keep gym data updated.
        </p>

        <h2>Database Connection</h2>

        <p>
            The system uses JDBC to connect Java code with the MySQL database. Data is inserted,
            retrieved, updated, and deleted using SQL queries written inside service classes.
        </p>
    </section>
</main>

<jsp:include page="footer.jsp" />

</body>
</html>