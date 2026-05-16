<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String contextPath = request.getContextPath();
    String currentPath = request.getRequestURI();

    String role = "";

    if (session != null && session.getAttribute("role") != null) {
        role = session.getAttribute("role").toString();
    }

    if ((role == null || role.trim().isEmpty()) && currentPath.contains("/admin/")) {
        role = "admin";
    } else if ((role == null || role.trim().isEmpty()) && currentPath.contains("/user/")) {
        role = "user";
    }
%>

<footer class="site-footer <%= "admin".equalsIgnoreCase(role) ? "admin-footer" : ("user".equalsIgnoreCase(role) ? "user-footer" : "public-footer") %>">

    <% if ("admin".equalsIgnoreCase(role)) { %>

        <div class="footer-cta">
            <p class="footer-tag">ADMIN CONTROL CENTER</p>
            <h2>Manage FitCore with clarity.</h2>
            <p>Control users, staff, facilities, equipment, and merchandise from one structured admin system.</p>
            <a href="<%= contextPath %>/admin/dashboard" class="footer-cta-btn">Back to Admin Dashboard</a>
        </div>

        <div class="footer-grid">

            <div class="footer-column">
                <h3>Admin Modules</h3>
                <a href="<%= contextPath %>/admin/dashboard">Dashboard</a>
                <a href="<%= contextPath %>/admin/users">Users</a>
                <a href="<%= contextPath %>/admin/staff">Staff</a>
                <a href="<%= contextPath %>/admin/facilities">Facilities</a>
                <a href="<%= contextPath %>/admin/equipment">Equipment</a>
                <a href="<%= contextPath %>/admin/merchandise">Merchandise</a>
            </div>

            <div class="footer-column">
                <h3>System Pages</h3>
                <a href="<%= contextPath %>/about">About FitCore</a>
                <a href="<%= contextPath %>/about-system">About the System</a>
                <a href="<%= contextPath %>/getting-started">Getting Started</a>
                <a href="<%= contextPath %>/help">Help Center</a>
                <a href="<%= contextPath %>/contact">Contact</a>
            </div>

            <div class="footer-column">
                <h3>Admin Notes</h3>
                <p>Use the admin dashboard to monitor database records and manage operational modules.</p>
            </div>
        </div>

    <% } else if ("user".equalsIgnoreCase(role)) { %>

        <div class="footer-cta">
            <p class="footer-tag">MEMBER AREA</p>
            <h2>Train harder. Track smarter.</h2>
            <p>Explore facilities, equipment, merchandise, and FitCore member information from your dashboard.</p>
            <a href="<%= contextPath %>/user/dashboard" class="footer-cta-btn">Back to Member Dashboard</a>
        </div>

        <div class="footer-grid">

            <div class="footer-column">
                <h3>Member Links</h3>
                <a href="<%= contextPath %>/user/dashboard">Dashboard</a>
                <a href="<%= contextPath %>/user/facilities">Facilities</a>
                <a href="<%= contextPath %>/user/equipment">Equipment</a>
                <a href="<%= contextPath %>/user/merchandise">Merchandise</a>
            </div>

            <div class="footer-column">
                <h3>Support</h3>
                <a href="<%= contextPath %>/about">About FitCore</a>
                <a href="<%= contextPath %>/about-system">About the System</a>
                <a href="<%= contextPath %>/getting-started">Getting Started</a>
                <a href="<%= contextPath %>/help">Help Center</a>
                <a href="<%= contextPath %>/contact">Contact</a>
            </div>

            <div class="footer-column">
                <h3>Member Notes</h3>
                <p>Check your membership status and browse gym resources from the member dashboard.</p>
                <p>Contact FitCore support if your membership or account information appears incorrect.</p>
            </div>

        </div>

    <% } else { %>

        <div class="footer-cta">
            <p class="footer-tag">FITCORE GYM SYSTEM</p>
            <h2>Build strength with better management.</h2>
            <p>A modern gym management system for users, staff, facilities, equipment, and merchandise.</p>
            <a href="<%= contextPath %>/login" class="footer-cta-btn">Login to Continue</a>
        </div>

        <div class="footer-grid">

            <div class="footer-column">
                <h3>Explore</h3>
                <a href="<%= contextPath %>/about">About FitCore</a>
                <a href="<%= contextPath %>/about-system">About the System</a>
                <a href="<%= contextPath %>/getting-started">Getting Started</a>
                <a href="<%= contextPath %>/help">Help Center</a>
                <a href="<%= contextPath %>/contact">Contact</a>
            </div>

            <div class="footer-column">
                <h3>Account</h3>
                <a href="<%= contextPath %>/login">Login</a>
                <a href="<%= contextPath %>/register">Register</a>
            </div>

            <div class="footer-column">
                <h3>System</h3>
                <p>FitCore uses Java Servlets, JSP, JDBC, MySQL, and MVC architecture.</p>
            </div>

        </div>

    <% } %>

    <div class="footer-bottom">
        <p>© 2026 FitCore Gym Management System. All Rights Reserved.</p>
        <div class="footer-bottom-links">
            <a href="<%= contextPath %>/about">About</a>
            <a href="<%= contextPath %>/help">Help</a>
            <a href="<%= contextPath %>/contact">Contact</a>
        </div>
    </div>

</footer>