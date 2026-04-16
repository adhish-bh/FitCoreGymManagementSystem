<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">

        <section class="hero-section">
            <div class="hero-content">
                <p class="hero-tag">FITCORE ADMIN CONTROL</p>
                <h1>Welcome Back, Admin</h1>
                <p class="hero-description">
                    Oversee users, staff, gym facilities, equipment, and merchandise from one streamlined control center.
                </p>
                <div class="hero-actions">
                    <a href="${pageContext.request.contextPath}/admin/staff" class="hero-btn primary-btn">Manage Staff</a>
                    <a href="${pageContext.request.contextPath}/admin/equipment" class="hero-btn secondary-btn">View Equipment</a>
                </div>
            </div>

            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/FITCORE.png" alt="FitCore Logo">
            </div>
        </section>

        <section class="stats-section">
    <div class="stat-card">
        <h3>Total Users</h3>
        <p><%= request.getAttribute("totalUsers") %></p>
    </div>

    <div class="stat-card">
        <h3>Total Staff</h3>
        <p><%= request.getAttribute("totalStaff") %></p>
    </div>

    <div class="stat-card">
        <h3>Total Facilities</h3>
        <p><%= request.getAttribute("totalFacilities") %></p>
    </div>

    <div class="stat-card">
        <h3>Total Equipment</h3>
        <p><%= request.getAttribute("totalEquipment") %></p>
    </div>

    <div class="stat-card">
        <h3>Merchandise Items</h3>
        <p><%= request.getAttribute("totalMerchandise") %></p>
    </div>
</section>

        <section class="about-system-section">
            <div class="section-heading">
                <p class="section-tag">ABOUT THE SYSTEM</p>
                <h2>Built for strong, simple gym operations</h2>
            </div>
            <p class="section-description">
                FitCore helps administrators manage the core operations of a modern gym. From tracking members and staff
                to organizing facilities, equipment, and merchandise, the system keeps daily management efficient and structured.
            </p>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">MANAGEMENT MODULES</p>
                <h2>Control every major area of the gym</h2>
            </div>

            <div class="module-grid">
                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/users.jpg" alt="Users">
                    <div class="module-card-content">
                        <h3>User Management</h3>
                        <p>Manage member profiles, roles, and gym access records.</p>
                        <a href="${pageContext.request.contextPath}/admin/users">Open Module</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/staff.jpg" alt="Staff">
                    <div class="module-card-content">
                        <h3>Staff Management</h3>
                        <p>Handle staff records, shifts, and role assignments.</p>
                        <a href="${pageContext.request.contextPath}/admin/staff">Open Module</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="Facilities">
                    <div class="module-card-content">
                        <h3>Facility Management</h3>
                        <p>Organize workout areas, rooms, and service spaces.</p>
                        <a href="${pageContext.request.contextPath}/admin/facilities">Open Module</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment">
                    <div class="module-card-content">
                        <h3>Equipment Management</h3>
                        <p>Monitor gym machines, quantities, and maintenance condition.</p>
                        <a href="${pageContext.request.contextPath}/admin/equipment">Open Module</a>
                    </div>
                </div>

                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise">
                    <div class="module-card-content">
                        <h3>Merchandise Management</h3>
                        <p>Track apparel, accessories, and product stock levels.</p>
                        <a href="${pageContext.request.contextPath}/admin/merchandise">Open Module</a>
                    </div>
                </div>
            </div>
        </section>

        <section class="admin-note-section">
            <div class="section-heading">
                <p class="section-tag">ADMIN NOTES</p>
                <h2>Today’s system overview</h2>
            </div>
            <div class="admin-note-box">
                <p>
                    Welcome to the FitCore control panel. Use this dashboard to monitor operations, review module data,
                    and manage the gym with confidence. Keep records updated, maintain staff coordination, and ensure the
                    equipment and facilities remain ready for peak performance.
                </p>
            </div>
        </section>

    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>