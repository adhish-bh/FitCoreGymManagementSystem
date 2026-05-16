<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%!
    public int getInt(Object value) {
        if (value == null) return 0;

        try {
            return Integer.parseInt(value.toString());
        } catch (Exception e) {
            return 0;
        }
    }
%>

<%
    int totalUsers = getInt(request.getAttribute("totalUsers"));
    int totalStaff = getInt(request.getAttribute("totalStaff"));
    int totalFacilities = getInt(request.getAttribute("totalFacilities"));
    int totalEquipment = getInt(request.getAttribute("totalEquipment"));
    int totalMerchandise = getInt(request.getAttribute("totalMerchandise"));

    int maxValue = Math.max(totalUsers, Math.max(totalStaff, Math.max(totalFacilities, Math.max(totalEquipment, totalMerchandise))));
    if (maxValue == 0) {
        maxValue = 1;
    }

    int userBar = (totalUsers * 100) / maxValue;
    int staffBar = (totalStaff * 100) / maxValue;
    int facilityBar = (totalFacilities * 100) / maxValue;
    int equipmentBar = (totalEquipment * 100) / maxValue;
    int merchandiseBar = (totalMerchandise * 100) / maxValue;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=50">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="dashboard-hero-grid">
        <div class="dashboard-hero-content">
            <p class="hero-tag">FITCORE ADMIN AREA</p>
            <h1>Admin Dashboard</h1>
            <p>
                Welcome back, Admin. Monitor users, staff, facilities, equipment, and merchandise
                through a clean visual overview.
            </p>
        </div>

        <div class="dashboard-hero-image">
            <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="FitCore Gym">
            <div class="hero-image-overlay">
                <h2>FitCore Gym</h2>
                <p>Train Harder. Build Power.</p>
            </div>
        </div>
    </section>

    <section class="dashboard-card-grid">
        <div class="stat-card">
            <span>Total Users</span>
            <h2><%= totalUsers %></h2>
            <p>Registered members</p>
        </div>

        <div class="stat-card">
            <span>Total Staff</span>
            <h2><%= totalStaff %></h2>
            <p>Active workforce</p>
        </div>

        <div class="stat-card">
            <span>Facilities</span>
            <h2><%= totalFacilities %></h2>
            <p>Available gym spaces</p>
        </div>

        <div class="stat-card">
            <span>Equipment</span>
            <h2><%= totalEquipment %></h2>
            <p>Tracked equipment</p>
        </div>

        <div class="stat-card">
            <span>Merchandise</span>
            <h2><%= totalMerchandise %></h2>
            <p>Store items</p>
        </div>
    </section>

    <section class="visual-dashboard-grid">

        <div class="visual-card large-visual-card">
            <div class="visual-card-header">
                <div>
                    <p class="section-tag">SYSTEM OVERVIEW</p>
                    <h2>Database Records</h2>
                </div>
            </div>

            <div class="bar-chart">
                <div class="bar-row">
                    <span>Users</span>
                    <div class="bar-track">
                        <div class="bar-fill" style="width:<%= userBar %>%"></div>
                    </div>
                    <strong><%= totalUsers %></strong>
                </div>

                <div class="bar-row">
                    <span>Staff</span>
                    <div class="bar-track">
                        <div class="bar-fill" style="width:<%= staffBar %>%"></div>
                    </div>
                    <strong><%= totalStaff %></strong>
                </div>

                <div class="bar-row">
                    <span>Facilities</span>
                    <div class="bar-track">
                        <div class="bar-fill" style="width:<%= facilityBar %>%"></div>
                    </div>
                    <strong><%= totalFacilities %></strong>
                </div>

                <div class="bar-row">
                    <span>Equipment</span>
                    <div class="bar-track">
                        <div class="bar-fill" style="width:<%= equipmentBar %>%"></div>
                    </div>
                    <strong><%= totalEquipment %></strong>
                </div>

                <div class="bar-row">
                    <span>Merchandise</span>
                    <div class="bar-track">
                        <div class="bar-fill" style="width:<%= merchandiseBar %>%"></div>
                    </div>
                    <strong><%= totalMerchandise %></strong>
                </div>
            </div>
        </div>

        <div class="visual-card">
            <div class="visual-card-header">
                <div>
                    <p class="section-tag">MEMBERSHIP</p>
                    <h2>Member Activity</h2>
                </div>
            </div>

            <div class="donut-wrapper">
                <div class="donut-chart"></div>
                <div>
                    <p><span class="dot red-dot"></span> Premium Members</p>
                    <p><span class="dot orange-dot"></span> Standard Members</p>
                    <p><span class="dot gray-dot"></span> Inactive Accounts</p>
                </div>
            </div>
        </div>

    </section>

    <section class="quick-action-section">
        <p class="section-tag">QUICK ACTIONS</p>
        <h2>Manage FitCore</h2>

        <div class="quick-action-grid">
            <a href="${pageContext.request.contextPath}/admin/users">Manage Users</a>
            <a href="${pageContext.request.contextPath}/admin/staff">Manage Staff</a>
            <a href="${pageContext.request.contextPath}/admin/facilities">Manage Facilities</a>
            <a href="${pageContext.request.contextPath}/admin/equipment">Manage Equipment</a>
            <a href="${pageContext.request.contextPath}/admin/merchandise">Manage Merchandise</a>
        </div>
    </section>

</main>

<jsp:include page="footer.jsp" />

</body>
</html>