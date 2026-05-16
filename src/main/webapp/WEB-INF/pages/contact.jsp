<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="info-page">

<jsp:include page="header.jsp" />

<main class="info-wrapper">
    <section class="info-container">
        <p class="info-tag">CONTACT</p>
        <h1>Contact FitCore Support</h1>

        <p>
            FitCore support can be contacted for system-related queries, technical issues, or future
            improvement suggestions. This page provides basic contact information for the system.
        </p>

        <div class="contact-box">
            <p><strong>Email:</strong> support@fitcore.com</p>
            <p><strong>Phone:</strong> +977-9800000000</p>
            <p><strong>Location:</strong> Kathmandu, Nepal</p>
            <p><strong>Support Hours:</strong> Sunday to Friday, 10:00 AM to 5:00 PM</p>
        </div>

        <h2>System Support</h2>

        <p>
            For technical issues, users should mention the page where the issue occurred, the action
            they were performing, and any error message displayed by the system.
        </p>
    </section>
</main>

<jsp:include page="footer.jsp" />

</body>
</html>