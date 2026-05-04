<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.UserModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%!
    public String safe(Object value) {
        if (value == null) return "";
        return value.toString()
            .replace("&", "&amp;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=20">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=20">
</head>

<body>
<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE USER MODULE</p>
            <h1>User Management</h1>
            <p class="hero-description">
                Review, update, and manage registered gym members and administrative users.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/users.jpg" alt="Users">
        </div>
    </section>

    <section class="module-section">
        <div class="section-heading action-heading">
            <div>
                <p class="section-tag">USER RECORDS</p>
                <h2>Registered Users</h2>
            </div>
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
                        <th>Actions</th>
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
                        <td><%= safe(user.getFullName()) %></td>
                        <td><%= safe(user.getEmail()) %></td>
                        <td><%= safe(user.getPhone()) %></td>
                        <td><%= safe(user.getRole()) %></td>
                        <td><%= safe(user.getMembershipType()) %></td>
                        <td><%= safe(user.getStatus()) %></td>
                        <td>
                            <button
                                type="button"
                                class="table-action-btn"
                                data-id="<%= user.getUserId() %>"
                                data-name="<%= safe(user.getFullName()) %>"
                                data-email="<%= safe(user.getEmail()) %>"
                                data-phone="<%= safe(user.getPhone()) %>"
                                data-role="<%= safe(user.getRole()) %>"
                                data-membership="<%= safe(user.getMembershipType()) %>"
                                data-status="<%= safe(user.getStatus()) %>"
                                onclick="openEditUserModal(this)">
                                Edit
                            </button>

                            <button
                                type="button"
                                class="table-delete-btn"
                                onclick="deleteUser('<%= user.getUserId() %>')">
                                Delete
                            </button>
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

<div id="userModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Edit User</h2>
            <button type="button" class="modal-close" onclick="closeUserModal()">×</button>
        </div>

        <p id="modalMessage" class="modal-message"></p>

        <form id="userForm">
            <input type="hidden" id="userId" name="userId">

            <input type="text" id="fullName" name="fullName" placeholder="Full Name" required>

            <input type="email" id="email" name="email" placeholder="Email Address" required>

            <input type="text" id="phone" name="phone" placeholder="Phone Number" maxlength="10" required>

            <select id="role" name="role" required>
                <option value="">Select Role</option>
                <option value="admin">Admin</option>
                <option value="user">User</option>
            </select>

            <select id="membershipType" name="membershipType" required>
                <option value="">Select Membership</option>
                <option value="Admin">Admin</option>
                <option value="Standard">Standard</option>
                <option value="Premium">Premium</option>
            </select>

            <select id="status" name="status" required>
                <option value="">Select Status</option>
                <option value="active">Active</option>
                <option value="inactive">Inactive</option>
            </select>

            <button type="submit" id="modalSubmitBtn">Update User</button>
        </form>
    </div>
</div>

<jsp:include page="footer.jsp" />

<script>
    function openEditUserModal(button) {
        document.getElementById("userId").value = button.dataset.id;
        document.getElementById("fullName").value = button.dataset.name;
        document.getElementById("email").value = button.dataset.email;
        document.getElementById("phone").value = button.dataset.phone;
        document.getElementById("role").value = button.dataset.role;
        document.getElementById("membershipType").value = button.dataset.membership;
        document.getElementById("status").value = button.dataset.status;

        document.getElementById("modalMessage").innerText = "";
        document.getElementById("userModal").classList.add("active");
    }

    function closeUserModal() {
        document.getElementById("userModal").classList.remove("active");
    }

    document.getElementById("userForm").addEventListener("submit", function(event) {
        event.preventDefault();

        let formData = new URLSearchParams(new FormData(this));

        fetch("${pageContext.request.contextPath}/admin/users", {
            method: "PUT",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: formData.toString()
        })
        .then(function(response) {
            return response.text().then(function(message) {
                if (response.ok) {
                    window.location.reload();
                } else {
                    document.getElementById("modalMessage").innerText = message;
                }
            });
        })
        .catch(function() {
            document.getElementById("modalMessage").innerText = "Something went wrong.";
        });
    });

    function deleteUser(id) {
        if (!confirm("Are you sure you want to delete this user?")) {
            return;
        }

        fetch("${pageContext.request.contextPath}/admin/users?id=" + id, {
            method: "DELETE"
        })
        .then(function(response) {
            return response.text().then(function(message) {
                if (response.ok) {
                    window.location.reload();
                } else {
                    alert(message);
                }
            });
        })
        .catch(function() {
            alert("Delete failed.");
        });
    }

    window.onclick = function(event) {
        let modal = document.getElementById("userModal");

        if (event.target === modal) {
            closeUserModal();
        }
    }
</script>

</body>
</html>