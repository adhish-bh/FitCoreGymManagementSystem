<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.FacilityModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Facilities - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE MEMBER FACILITIES</p>
                <h1>Explore Facilities</h1>
                <p class="hero-description">
                    View available workout spaces, specialized rooms, and facility details inside FitCore.
                </p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="Facilities">
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">AVAILABLE FACILITIES</p>
                <h2>Spaces Built for Training</h2>
            </div>

            <div class="module-grid">
                <%
                    List<FacilityModel> facilityList = (List<FacilityModel>) request.getAttribute("facilityList");
                    if (facilityList != null && !facilityList.isEmpty()) {
                        for (FacilityModel facility : facilityList) {
                %>
                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/module-facility.jpg" alt="Facility">
                    <div class="module-card-content">
                        <h3><%= facility.getFacilityName() %></h3>
                        <p><strong>Type:</strong> <%= facility.getFacilityType() %></p>
                        <p><strong>Capacity:</strong> <%= facility.getCapacity() %></p>
                        <p><strong>Status:</strong> <%= facility.getAvailabilityStatus() %></p>
                        <p><%= facility.getDescription() %></p>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <p>No facilities available.</p>
                <%
                    }
                %>
            </div>
        </section>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>