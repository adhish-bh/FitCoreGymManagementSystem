<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.UserModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE USER MODULE</p>
                <h1>User Management</h1>
                <p class="hero-description">View registered members and manage user records.</p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/users.jpg" alt="Users">
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">REGISTERED MEMBERS</p>
                <h2>User Records</h2>
            </div>

            <div class="table-wrapper">
                <table class="styled-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                            <th>Membership</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<UserModel> userList = (List<UserModel>) request.getAttribute("userList");
                            if (userList != null && !userList.isEmpty()) {
                                for (UserModel user : userList) {
                        %>
                        <tr>
                            <td><%= user.getUserId() %></td>
                            <td><%= user.getFullName() %></td>
                            <td><%= user.getEmail() %></td>
                            <td><%= user.getPhone() %></td>
                            <td><%= user.getRole() %></td>
                            <td><%= user.getMembershipType() %></td>
                            <td><%= user.getStatus() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/users?action=delete&id=<%= user.getUserId() %>"
                                   onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="8" style="text-align:center;">No users found.</td>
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