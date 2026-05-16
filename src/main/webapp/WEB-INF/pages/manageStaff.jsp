<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.fitcore.model.StaffModel" %>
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
    List<StaffModel> originalStaffList = (List<StaffModel>) request.getAttribute("staffList");
    List<StaffModel> staffList = new ArrayList<StaffModel>();

    if (originalStaffList != null) {
        staffList.addAll(originalStaffList);
    }

    String sort = request.getParameter("sort");

    if ("salary".equals(sort)) {
        DSAAlgorithms.sortStaffBySalary(staffList);
    }

    String stackMessage = "";
    String stackAction = request.getParameter("stackAction");

    if ("push".equals(stackAction)) {
        String actionText = request.getParameter("actionText");

        if (actionText != null && !actionText.trim().isEmpty()) {
            DSAStore.pushAdminAction(actionText.trim());
            stackMessage = "Recent admin activity added.";
        } else {
            stackMessage = "Activity cannot be empty.";
        }
    } else if ("pop".equals(stackAction)) {
        String removedAction = DSAStore.popAdminAction();

        if (removedAction == null) {
            stackMessage = "No recent admin activity available.";
        } else {
            stackMessage = "Removed latest activity: " + removedAction;
        }
    }

    List<String> adminActionStack = DSAStore.getAdminActionStackItems();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Management - FitCore</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=58">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=57">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE STAFF MODULE</p>
            <h1>Staff Management</h1>
            <p class="hero-description">
                Review, add, update, sort, and manage FitCore staff records.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/staff.jpg" alt="Staff Management">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">STAFF TOOLS</p>
                <h2>Manage Staff Records</h2>
                <p>Use quick tools to organize staff records and track recent admin activity.</p>
            </div>
        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Sort Staff</span>
                <a href="${pageContext.request.contextPath}/admin/staff?sort=salary">Salary</a>
                <a href="${pageContext.request.contextPath}/admin/staff">Reset</a>
            </div>

            <% if ("salary".equals(sort)) { %>
                <div class="tool-result">
                    Staff records are currently sorted by salary.
                </div>
            <% } %>

        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Recent Admin Activity</span>
            </div>

            <form method="get" action="${pageContext.request.contextPath}/admin/staff" class="tool-search-form">
                <input type="hidden" name="stackAction" value="push">
                <input type="text" name="actionText" placeholder="Example: Updated trainer salary" required>
                <button type="submit">Add Activity</button>
            </form>

            <form method="get" action="${pageContext.request.contextPath}/admin/staff" class="tool-search-form">
                <input type="hidden" name="stackAction" value="pop">
                <button type="submit">Remove Latest</button>
            </form>

            <% if (stackMessage != null && !stackMessage.trim().isEmpty()) { %>
                <div class="tool-result">
                    <%= safe(stackMessage) %>
                </div>
            <% } %>

            <div class="tool-result muted">
                <strong>Latest Activities:</strong>

                <% if (adminActionStack != null && !adminActionStack.isEmpty()) { %>
                    <ol style="margin-top: 10px; margin-left: 20px;">
                        <% for (String item : adminActionStack) { %>
                            <li><%= safe(item) %></li>
                        <% } %>
                    </ol>
                <% } else { %>
                    <span>No recent activity stored.</span>
                <% } %>
            </div>

        </div>

    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">STAFF RECORDS</p>
                <h2>Current Staff Members</h2>
                <p>Search, add, edit, and remove FitCore staff records.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="staffSearch" placeholder="Search staff...">
            </div>

            <button type="button" class="open-modal-btn" onclick="openAddStaffModal()">+ Add Staff</button>
        </div>

        <div class="table-wrapper">
            <table class="styled-table" id="staffTable">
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
                    if (staffList != null && !staffList.isEmpty()) {
                        for (StaffModel staff : staffList) {
                %>
                    <tr>
                        <td><%= staff.getStaffId() %></td>
                        <td><%= safe(staff.getFullName()) %></td>
                        <td><%= safe(staff.getEmail()) %></td>
                        <td><%= safe(staff.getPhone()) %></td>
                        <td><%= safe(staff.getPosition()) %></td>
                        <td><%= safe(staff.getShiftTime()) %></td>
                        <td><%= staff.getSalary() %></td>

                        <td>
                            <span class="status-text status-<%= safe(staff.getStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(staff.getStatus()) %>
                            </span>
                        </td>

                        <td>
                            <div class="action-buttons">
                                <button
                                    type="button"
                                    class="table-action-btn"
                                    data-id="<%= staff.getStaffId() %>"
                                    data-name="<%= safe(staff.getFullName()) %>"
                                    data-email="<%= safe(staff.getEmail()) %>"
                                    data-phone="<%= safe(staff.getPhone()) %>"
                                    data-position="<%= safe(staff.getPosition()) %>"
                                    data-shift="<%= safe(staff.getShiftTime()) %>"
                                    data-salary="<%= staff.getSalary() %>"
                                    data-status="<%= safe(staff.getStatus()) %>"
                                    onclick="openEditStaffModal(this)">
                                    Edit
                                </button>

                                <button
                                    type="button"
                                    class="table-delete-btn"
                                    onclick="deleteStaff('<%= staff.getStaffId() %>')">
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
                        <td colspan="9">No staff records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<div id="staffModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Add Staff</h2>
            <button type="button" class="modal-close" onclick="closeStaffModal()">&times;</button>
        </div>

        <p id="modalMessage" class="modal-message"></p>

        <form id="staffForm">
            <input type="hidden" id="staffId" name="staffId">

            <input type="text" id="fullName" name="fullName" placeholder="Full Name" required>

            <input type="email" id="email" name="email" placeholder="Email Address" required>

            <input type="text" id="phone" name="phone" placeholder="Phone Number" maxlength="10" required>

            <input type="text" id="position" name="position" placeholder="Position" required>

            <select id="shiftTime" name="shiftTime" required>
                <option value="">Select Shift</option>
                <option value="Morning">Morning</option>
                <option value="Evening">Evening</option>
                <option value="Full Day">Full Day</option>
            </select>

            <input type="number" id="salary" name="salary" placeholder="Salary" min="1" step="0.01" required>

            <select id="status" name="status" required>
                <option value="">Select Status</option>
                <option value="active">Active</option>
                <option value="inactive">Inactive</option>
            </select>

            <button type="submit" id="modalSubmitBtn">Add Staff</button>
        </form>
    </div>
</div>

<jsp:include page="footer.jsp" />

<script>
    let editMode = false;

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

    function openAddStaffModal() {
        editMode = false;

        document.getElementById("staffForm").reset();
        document.getElementById("staffId").value = "";
        document.getElementById("modalTitle").innerText = "Add Staff";
        document.getElementById("modalSubmitBtn").innerText = "Add Staff";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("staffModal").classList.add("active");
    }

    function openEditStaffModal(button) {
        editMode = true;

        document.getElementById("staffId").value = button.dataset.id;
        document.getElementById("fullName").value = button.dataset.name;
        document.getElementById("email").value = button.dataset.email;
        document.getElementById("phone").value = button.dataset.phone;
        document.getElementById("position").value = button.dataset.position;
        document.getElementById("shiftTime").value = button.dataset.shift;
        document.getElementById("salary").value = button.dataset.salary;
        document.getElementById("status").value = button.dataset.status;

        document.getElementById("modalTitle").innerText = "Edit Staff";
        document.getElementById("modalSubmitBtn").innerText = "Update Staff";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("staffModal").classList.add("active");
    }

    function closeStaffModal() {
        document.getElementById("staffModal").classList.remove("active");
    }

    document.getElementById("staffForm").addEventListener("submit", function(event) {
        event.preventDefault();

        let formData = new URLSearchParams(new FormData(this));
        let methodName = editMode ? "PUT" : "POST";

        fetch("${pageContext.request.contextPath}/admin/staff", {
            method: methodName,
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

    function deleteStaff(id) {
        if (!confirm("Are you sure you want to delete this staff record?")) {
            return;
        }

        fetch("${pageContext.request.contextPath}/admin/staff?id=" + id, {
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
        let modal = document.getElementById("staffModal");

        if (event.target === modal) {
            closeStaffModal();
        }
    }

    searchTable("staffSearch", "staffTable");
</script>

</body>
</html>