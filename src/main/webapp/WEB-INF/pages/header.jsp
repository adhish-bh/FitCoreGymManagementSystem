<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<header class="top-navbar">
    <div class="nav-left">
        <a href="${pageContext.request.contextPath}/home" class="brand">FITCORE</a>
    </div>

    <nav class="nav-center">
        <%
            String role = (String) session.getAttribute("role");
            if ("admin".equalsIgnoreCase(role)) {
        %>
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/users">Users</a>
            <a href="${pageContext.request.contextPath}/admin/staff">Staff</a>
            <a href="${pageContext.request.contextPath}/admin/facilities">Facilities</a>
            <a href="${pageContext.request.contextPath}/admin/equipment">Equipment</a>
            <a href="${pageContext.request.contextPath}/admin/merchandise">Merchandise</a>
        <%
            } else if ("user".equalsIgnoreCase(role)) {
        %>
            <a href="${pageContext.request.contextPath}/user/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/user/facilities">Facilities</a>
            <a href="${pageContext.request.contextPath}/user/equipment">Equipment</a>
            <a href="${pageContext.request.contextPath}/user/merchandise">Merchandise</a>
        <%
            }
        %>
    </nav>

    <div class="nav-right">
        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>
    </div>
</header>