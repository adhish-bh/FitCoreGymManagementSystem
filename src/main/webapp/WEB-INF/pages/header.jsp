<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String contextPath = request.getContextPath();
    String currentPath = request.getRequestURI();

    String role = "";
    String fullName = "";

    if (session != null && session.getAttribute("role") != null) {
        role = session.getAttribute("role").toString();
    }

    if (session != null && session.getAttribute("fullName") != null) {
        fullName = session.getAttribute("fullName").toString();
    }

    /*
        Fallback:
        Your protected /admin/* and /user/* pages are already controlled by AuthenticationFilter.
        This fallback prevents the header from showing Login/Register on protected pages
        if session reading becomes inconsistent.
    */
    if ((role == null || role.trim().isEmpty()) && currentPath.contains("/admin/")) {
        role = "admin";
        fullName = "Admin";
    } else if ((role == null || role.trim().isEmpty()) && currentPath.contains("/user/")) {
        role = "user";
        fullName = "Member";
    }

    String logoLink = contextPath + "/login";

    if ("admin".equalsIgnoreCase(role)) {
        logoLink = contextPath + "/admin/dashboard";
    } else if ("user".equalsIgnoreCase(role)) {
        logoLink = contextPath + "/user/dashboard";
    }
%>

<header class="top-navbar">

    <div class="nav-brand-area">
        <a href="<%= logoLink %>" class="brand-logo">FITCORE</a>
    </div>

    <nav class="nav-menu">

        <% if ("admin".equalsIgnoreCase(role)) { %>

            <a class="<%= currentPath.contains("/admin/dashboard") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/dashboard">Dashboard</a>

            <a class="<%= currentPath.contains("/admin/users") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/users">Users</a>

            <a class="<%= currentPath.contains("/admin/staff") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/staff">Staff</a>

            <a class="<%= currentPath.contains("/admin/facilities") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/facilities">Facilities</a>

            <a class="<%= currentPath.contains("/admin/equipment") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/equipment">Equipment</a>

            <a class="<%= currentPath.contains("/admin/merchandise") ? "active-nav" : "" %>"
               href="<%= contextPath %>/admin/merchandise">Merchandise</a>

        <% } else if ("user".equalsIgnoreCase(role)) { %>

            <a class="<%= currentPath.contains("/user/dashboard") ? "active-nav" : "" %>"
               href="<%= contextPath %>/user/dashboard">Dashboard</a>

            <a class="<%= currentPath.contains("/user/facilities") ? "active-nav" : "" %>"
               href="<%= contextPath %>/user/facilities">Facilities</a>

            <a class="<%= currentPath.contains("/user/equipment") ? "active-nav" : "" %>"
               href="<%= contextPath %>/user/equipment">Equipment</a>

            <a class="<%= currentPath.contains("/user/merchandise") ? "active-nav" : "" %>"
               href="<%= contextPath %>/user/merchandise">Merchandise</a>

            <a class="<%= currentPath.contains("/about") ? "active-nav" : "" %>"
               href="<%= contextPath %>/about">About</a>

            <a class="<%= currentPath.contains("/help") ? "active-nav" : "" %>"
               href="<%= contextPath %>/help">Help</a>

        <% } else { %>

            <a class="<%= currentPath.contains("/login") ? "active-nav" : "" %>"
               href="<%= contextPath %>/login">Login</a>

            <a class="<%= currentPath.contains("/register") ? "active-nav" : "" %>"
               href="<%= contextPath %>/register">Register</a>

        <% } %>

    </nav>

    <div class="nav-action-area">
        <% if ("admin".equalsIgnoreCase(role) || "user".equalsIgnoreCase(role)) { %>
            <span class="nav-user-name"><%= fullName %></span>
            <a href="<%= contextPath %>/logout" class="logout-link">Logout</a>
        <% } %>
    </div>

</header>