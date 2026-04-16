<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.StaffModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">

        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE STAFF MODULE</p>
                <h1>Staff Management</h1>
                <p class="hero-description">
                    Add, update, review, and manage staff records for trainers, receptionists, and other gym personnel.
                </p>
            </div>

            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/FITCORE.png" alt="FitCore Logo">
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">STAFF FORM</p>
                <h2><%= request.getAttribute("editStaff") != null ? "Update Staff Details" : "Add New Staff Member" %></h2>
            </div>

            <% if(request.getAttribute("error") != null) { %>
                <p class="error"><%= request.getAttribute("error") %></p>
            <% } %>

            <%
                StaffModel editStaff = (StaffModel) request.getAttribute("editStaff");
            %>

            <div class="form-box">
                <form action="${pageContext.request.contextPath}/admin/staff" method="post">
                    <input type="hidden" name="staffId" value="<%= editStaff != null ? editStaff.getStaffId() : "" %>">

                    <input type="text" name="fullName" placeholder="Full Name"
                           value="<%= editStaff != null ? editStaff.getFullName() : "" %>" required>

                    <input type="email" name="email" placeholder="Email Address"
                           value="<%= editStaff != null ? editStaff.getEmail() : "" %>">

                    <input type="text" name="phone" placeholder="Phone Number"
                           value="<%= editStaff != null ? editStaff.getPhone() : "" %>">

                    <input type="text" name="position" placeholder="Position"
                           value="<%= editStaff != null ? editStaff.getPosition() : "" %>" required>

                    <select name="shiftTime" required>
                        <option value="">Select Shift</option>
                        <option value="Morning" <%= editStaff != null && "Morning".equals(editStaff.getShiftTime()) ? "selected" : "" %>>Morning</option>
                        <option value="Evening" <%= editStaff != null && "Evening".equals(editStaff.getShiftTime()) ? "selected" : "" %>>Evening</option>
                    </select>

                    <input type="text" name="salary" placeholder="Salary"
                           value="<%= editStaff != null ? editStaff.getSalary() : "" %>" required>

                    <select name="status" required>
                        <option value="">Select Status</option>
                        <option value="active" <%= editStaff != null && "active".equals(editStaff.getStatus()) ? "selected" : "" %>>Active</option>
                        <option value="inactive" <%= editStaff != null && "inactive".equals(editStaff.getStatus()) ? "selected" : "" %>>Inactive</option>
                    </select>

                    <button type="submit">
                        <%= editStaff != null ? "Update Staff" : "Add Staff" %>
                    </button>
                </form>
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">STAFF RECORDS</p>
                <h2>Current Staff Members</h2>
            </div>

<div class="table-wrapper">
    <table class="styled-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Position</th>
                <th>Shift</th>
                <th>Salary</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<StaffModel> staffList = (List<StaffModel>) request.getAttribute("staffList");
                if (staffList != null && !staffList.isEmpty()) {
                    for (StaffModel staff : staffList) {
            %>
            <tr>
                <td><%= staff.getStaffId() %></td>
                <td><%= staff.getFullName() %></td>
                <td><%= staff.getEmail() %></td>
                <td><%= staff.getPhone() %></td>
                <td><%= staff.getPosition() %></td>
                <td><%= staff.getShiftTime() %></td>
                <td><%= staff.getSalary() %></td>
                <td><%= staff.getStatus() %></td>
                <td>
                    <a href="${pageContext.request.contextPath}/admin/staff?action=edit&id=<%= staff.getStaffId() %>">Edit</a>
                    |
                    <a href="${pageContext.request.contextPath}/admin/staff?action=delete&id=<%= staff.getStaffId() %>"
                       onclick="return confirm('Are you sure you want to delete this staff member?');">Delete</a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="9" style="text-align:center;">No staff records found.</td>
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