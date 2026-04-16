<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.FacilityModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Facility Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE FACILITY MODULE</p>
                <h1>Facility Management</h1>
                <p class="hero-description">Manage gym spaces, rooms, capacity, and availability.</p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="Facilities">
            </div>
        </section>

        <%
            FacilityModel editFacility = (FacilityModel) request.getAttribute("editFacility");
        %>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">FACILITY FORM</p>
                <h2><%= editFacility != null ? "Update Facility" : "Add Facility" %></h2>
            </div>

            <div class="form-box">
                <form action="${pageContext.request.contextPath}/admin/facilities" method="post">
                    <input type="hidden" name="facilityId" value="<%= editFacility != null ? editFacility.getFacilityId() : "" %>">

                    <input type="text" name="facilityName" placeholder="Facility Name"
                           value="<%= editFacility != null ? editFacility.getFacilityName() : "" %>" required>

                    <input type="text" name="facilityType" placeholder="Facility Type"
                           value="<%= editFacility != null ? editFacility.getFacilityType() : "" %>" required>

                    <input type="number" name="capacity" placeholder="Capacity"
                           value="<%= editFacility != null ? editFacility.getCapacity() : "" %>" required>

                    <select name="availabilityStatus" required>
                        <option value="">Select Availability</option>
                        <option value="available" <%= editFacility != null && "available".equals(editFacility.getAvailabilityStatus()) ? "selected" : "" %>>Available</option>
                        <option value="maintenance" <%= editFacility != null && "maintenance".equals(editFacility.getAvailabilityStatus()) ? "selected" : "" %>>Maintenance</option>
                    </select>

                    <input type="text" name="description" placeholder="Description"
                           value="<%= editFacility != null ? editFacility.getDescription() : "" %>" required>

                    <button type="submit"><%= editFacility != null ? "Update Facility" : "Add Facility" %></button>
                </form>
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">FACILITY RECORDS</p>
                <h2>Available Facilities</h2>
            </div>

            <div class="table-wrapper">
                <table class="styled-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Type</th>
                            <th>Capacity</th>
                            <th>Status</th>
                            <th>Description</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<FacilityModel> facilityList = (List<FacilityModel>) request.getAttribute("facilityList");
                            if (facilityList != null && !facilityList.isEmpty()) {
                                for (FacilityModel facility : facilityList) {
                        %>
                        <tr>
                            <td><%= facility.getFacilityId() %></td>
                            <td><%= facility.getFacilityName() %></td>
                            <td><%= facility.getFacilityType() %></td>
                            <td><%= facility.getCapacity() %></td>
                            <td><%= facility.getAvailabilityStatus() %></td>
                            <td><%= facility.getDescription() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/facilities?action=edit&id=<%= facility.getFacilityId() %>">Edit</a>
                                |
                                <a href="${pageContext.request.contextPath}/admin/facilities?action=delete&id=<%= facility.getFacilityId() %>"
                                   onclick="return confirm('Delete this facility?');">Delete</a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="7" style="text-align:center;">No facilities found.</td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>