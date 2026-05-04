<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<footer class="site-footer">
    <div class="footer-cta">
        <h2>Find your strength today.</h2>
        <p>Manage members, staff, equipment, and facilities with the FitCore Gym Management System.</p>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="footer-cta-btn">Go to Dashboard</a>
    </div>

    <div class="footer-grid">
        <div class="footer-column">
           <a href="${pageContext.request.contextPath}/about">About FitCore</a>
<a href="${pageContext.request.contextPath}/about-system">About the System</a>
<a href="${pageContext.request.contextPath}/getting-started">Getting Started</a>
<a href="${pageContext.request.contextPath}/help">Help Center</a>
<a href="${pageContext.request.contextPath}/contact">Contact</a>
        </div>

        <div class="footer-column">
            <h3>Management</h3>
            <a href="${pageContext.request.contextPath}/admin/users">Users</a>
            <a href="${pageContext.request.contextPath}/admin/staff">Staff</a>
            <a href="${pageContext.request.contextPath}/admin/facilities">Facilities</a>
            <a href="${pageContext.request.contextPath}/admin/equipment">Equipment</a>
            <a href="${pageContext.request.contextPath}/admin/merchandise">Merchandise</a>
        </div>

        <div class="footer-column">
            <h3>Operations</h3>
            <a href="#">Memberships</a>
            <a href="#">Training Programs</a>
            <a href="#">Announcements</a>
            <a href="#">Quick Actions</a>
        </div>

        <div class="footer-column">
            <h3>Stay Updated</h3>
            <p class="footer-subscribe-text">Subscribe for gym updates and admin announcements.</p>
            <form class="footer-subscribe-form">
                <input type="email" placeholder="Enter email">
                <button type="button">Subscribe</button>
            </form>
        </div>
    </div>

    <div class="footer-bottom">
        <p>© 2026 FitCore Gym Management System. All Rights Reserved.</p>
        <div class="footer-links">
            <a href="#">Terms</a>
            <a href="#">Privacy</a>
            <a href="#">Cookies</a>
            <a href="#">Disclaimer</a>
        </div>
    </div>
</footer>