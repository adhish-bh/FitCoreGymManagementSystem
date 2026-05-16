<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.fitcore.model.UserModel" %>
<%@ page import="com.fitcore.dsa.DSAAlgorithms" %>
<%@ page import="com.fitcore.dsa.DSAStore" %>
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

<%
    List<UserModel> originalUserList = (List<UserModel>) request.getAttribute("userList");
    List<UserModel> userList = new ArrayList<UserModel>();

    if (originalUserList != null) {
        userList.addAll(originalUserList);
    }

    String sort = request.getParameter("sort");

    if ("name".equals(sort)) {
        DSAAlgorithms.sortUsersByName(userList);
    } else if ("email".equals(sort)) {
        DSAAlgorithms.sortUsersByEmail(userList);
    }

    String binaryEmail = request.getParameter("binaryEmail");
    UserModel binaryResult = null;
    boolean binarySearchUsed = false;

    if (binaryEmail != null && !binaryEmail.trim().isEmpty()) {
        binarySearchUsed = true;

        List<UserModel> sortedEmailList = new ArrayList<UserModel>();
        sortedEmailList.addAll(userList);

        DSAAlgorithms.sortUsersByEmail(sortedEmailList);
        binaryResult = DSAAlgorithms.binarySearchUserByEmail(sortedEmailList, binaryEmail);
    }

    String queueMessage = "";
    String queueAction = request.getParameter("queueAction");

    if ("enqueue".equals(queueAction)) {
        String requestText = request.getParameter("requestText");

        if (requestText != null && !requestText.trim().isEmpty()) {
            DSAStore.addMembershipRequest(requestText.trim());
            queueMessage = "Membership request added.";
        } else {
            queueMessage = "Request cannot be empty.";
        }
    } else if ("dequeue".equals(queueAction)) {
        String processedRequest = DSAStore.processMembershipRequest();

        if (processedRequest == null) {
            queueMessage = "No pending membership requests.";
        } else {
            queueMessage = "Processed request: " + processedRequest;
        }
    }

    List<String> membershipQueue = DSAStore.getMembershipQueueItems();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management - FitCore</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=58">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=57">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE USER MODULE</p>
            <h1>User Management</h1>
            <p class="hero-description">
                Review, update, search, sort, and manage registered FitCore users.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/users.jpg" alt="Users">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">USER TOOLS</p>
                <h2>Manage User Records</h2>
                <p>Use quick tools to organize records, find users, and handle membership requests.</p>
            </div>
        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Sort Users</span>
                <a href="${pageContext.request.contextPath}/admin/users?sort=name">Name</a>
                <a href="${pageContext.request.contextPath}/admin/users?sort=email">Email</a>
                <a href="${pageContext.request.contextPath}/admin/users">Reset</a>
            </div>

            <form method="get" action="${pageContext.request.contextPath}/admin/users" class="tool-search-form">
                <input type="email" name="binaryEmail" placeholder="Find user by email"
                       value="<%= safe(binaryEmail) %>" required>
                <button type="submit">Find</button>
            </form>

            <% if ("name".equals(sort)) { %>
                <div class="tool-result">
                    Users are currently sorted by name.
                </div>
            <% } else if ("email".equals(sort)) { %>
                <div class="tool-result">
                    Users are currently sorted by email.
                </div>
            <% } %>

            <% if (binarySearchUsed) { %>
                <% if (binaryResult != null) { %>
                    <div class="tool-result">
                        Found user:
                        <strong><%= safe(binaryResult.getFullName()) %></strong>
                        |
                        <%= safe(binaryResult.getEmail()) %>
                        |
                        <%= safe(binaryResult.getRole()) %>
                    </div>
                <% } else { %>
                    <div class="tool-result muted">
                        No user found for: <strong><%= safe(binaryEmail) %></strong>
                    </div>
                <% } %>
            <% } %>

        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Membership Requests</span>
            </div>

            <form method="get" action="${pageContext.request.contextPath}/admin/users" class="tool-search-form">
                <input type="hidden" name="queueAction" value="enqueue">
                <input type="text" name="requestText" placeholder="Example: Upgrade user to Premium" required>
                <button type="submit">Add Request</button>
            </form>

            <form method="get" action="${pageContext.request.contextPath}/admin/users" class="tool-search-form">
                <input type="hidden" name="queueAction" value="dequeue">
                <button type="submit">Process Next</button>
            </form>

            <% if (queueMessage != null && !queueMessage.trim().isEmpty()) { %>
                <div class="tool-result">
                    <%= safe(queueMessage) %>
                </div>
            <% } %>

            <div class="tool-result muted">
                <strong>Pending Requests:</strong>
                <% if (membershipQueue != null && !membershipQueue.isEmpty()) { %>
                    <ol style="margin-top: 10px; margin-left: 20px;">
                        <% for (String item : membershipQueue) { %>
                            <li><%= safe(item) %></li>
                        <% } %>
                    </ol>
                <% } else { %>
                    <span>No pending membership requests.</span>
                <% } %>
            </div>

        </div>

    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">USER RECORDS</p>
                <h2>Registered Users</h2>
                <p>Search, review, update, and remove registered FitCore users.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="userSearch" placeholder="Search users...">
            </div>
        </div>

        <div class="table-wrapper">
            <table class="styled-table" id="userTable">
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

                        <td>
                            <span class="status-text status-<%= safe(user.getStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(user.getStatus()) %>
                            </span>
                        </td>

                        <td>
                            <div class="action-buttons">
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
                            </div>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr class="no-record-row">
                        <td colspan="8">No users found.</td>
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
            <button type="button" class="modal-close" onclick="closeUserModal()">&times;</button>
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
    function searchTable(inputId, tableId) {
        let input = document.getElementById(inputId);
        let table = document.getElementById(tableId);

        if (!input || !table) {
            return;
        }

        input.addEventListener("keyup", function () {
            let filter = input.value.toLowerCase();
            let tbody = table.getElementsByTagName("tbody")[0];
            let rows = tbody.getElementsByTagName("tr");

            for (let i = 0; i < rows.length; i++) {
                let rowText = rows[i].innerText.toLowerCase();

                if (rowText.indexOf(filter) > -1) {
                    rows[i].style.display = "";
                } else {
                    rows[i].style.display = "none";
                }
            }
        });
    }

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

    searchTable("userSearch", "userTable");
</script>

</body>
</html>