<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.StaffModel" %>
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
    <title>Staff Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=20">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=20">
</head>

<body>
<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE STAFF MODULE</p>
            <h1>Staff Management</h1>
            <p class="hero-description">
                Review, add, update, and manage staff records for trainers, receptionists, and gym personnel.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/FITCORE.png" alt="FitCore Logo">
        </div>
    </section>

    <section class="module-section">
        <div class="section-heading action-heading">
            <div>
                <p class="section-tag">STAFF RECORDS</p>
                <h2>Current Staff Members</h2>
            </div>

            <button type="button" class="open-modal-btn" onclick="openAddStaffModal()">+ Add Staff</button>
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
                        <td><%= safe(staff.getFullName()) %></td>
                        <td><%= safe(staff.getEmail()) %></td>
                        <td><%= safe(staff.getPhone()) %></td>
                        <td><%= safe(staff.getPosition()) %></td>
                        <td><%= safe(staff.getShiftTime()) %></td>
                        <td><%= staff.getSalary() %></td>
                        <td><%= safe(staff.getStatus()) %></td>
                        <td>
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

<div id="staffModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Add Staff</h2>
            <button type="button" class="modal-close" onclick="closeStaffModal()">×</button>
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

            <input type="number" id="salary" name="salary" placeholder="Salary" required>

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
        if (!confirm("Are you sure you want to delete this staff member?")) {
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
</script>
</body>
</html>