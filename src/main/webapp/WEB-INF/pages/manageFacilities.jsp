<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.FacilityModel" %>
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
    <title>Facility Management - FitCore</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=58">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=57">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE FACILITY MODULE</p>
            <h1>Facility Management</h1>
            <p class="hero-description">
                Manage gym spaces, training zones, room capacity, availability status, and facility descriptions.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/facility.jpg" alt="Facility Management">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">FACILITY RECORDS</p>
                <h2>Available Facilities</h2>
                <p>Search, add, edit, and remove FitCore facility records.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="facilitySearch" placeholder="Search facilities...">
            </div>

            <button type="button" class="open-modal-btn" onclick="openAddFacilityModal()">+ Add Facility</button>
        </div>

        <div class="table-wrapper">
            <table class="styled-table" id="facilityTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Facility Name</th>
                        <th>Facility Type</th>
                        <th>Capacity</th>
                        <th>Status</th>
                        <th>Description</th>
                        <th>Actions</th>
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
                        <td><%= safe(facility.getFacilityName()) %></td>
                        <td><%= safe(facility.getFacilityType()) %></td>
                        <td><%= facility.getCapacity() %></td>

                        <td>
                            <span class="status-text status-<%= safe(facility.getAvailabilityStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(facility.getAvailabilityStatus()) %>
                            </span>
                        </td>

                        <td><%= safe(facility.getDescription()) %></td>

                        <td>
                            <div class="action-buttons">
                                <button
                                    type="button"
                                    class="table-action-btn"
                                    data-id="<%= facility.getFacilityId() %>"
                                    data-name="<%= safe(facility.getFacilityName()) %>"
                                    data-type="<%= safe(facility.getFacilityType()) %>"
                                    data-capacity="<%= facility.getCapacity() %>"
                                    data-status="<%= safe(facility.getAvailabilityStatus()) %>"
                                    data-description="<%= safe(facility.getDescription()) %>"
                                    onclick="openEditFacilityModal(this)">
                                    Edit
                                </button>

                                <button
                                    type="button"
                                    class="table-delete-btn"
                                    onclick="deleteFacility('<%= facility.getFacilityId() %>')">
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
                        <td colspan="7">No facility records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<div id="facilityModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Add Facility</h2>
            <button type="button" class="modal-close" onclick="closeFacilityModal()">&times;</button>
        </div>

        <p id="modalMessage" class="modal-message"></p>

        <form id="facilityForm">
            <input type="hidden" id="facilityId" name="facilityId">

            <input type="text" id="facilityName" name="facilityName" placeholder="Facility Name" required>

            <input type="text" id="facilityType" name="facilityType" placeholder="Facility Type" required>

            <input type="number" id="capacity" name="capacity" placeholder="Capacity" min="1" required>

            <select id="availabilityStatus" name="availabilityStatus" required>
                <option value="">Select Status</option>
                <option value="available">Available</option>
                <option value="maintenance">Maintenance</option>
                <option value="inactive">Inactive</option>
            </select>

            <input type="text" id="description" name="description" placeholder="Description" required>

            <button type="submit" id="modalSubmitBtn">Add Facility</button>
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

    function openAddFacilityModal() {
        editMode = false;

        document.getElementById("facilityForm").reset();
        document.getElementById("facilityId").value = "";
        document.getElementById("modalTitle").innerText = "Add Facility";
        document.getElementById("modalSubmitBtn").innerText = "Add Facility";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("facilityModal").classList.add("active");
    }

    function openEditFacilityModal(button) {
        editMode = true;

        document.getElementById("facilityId").value = button.dataset.id;
        document.getElementById("facilityName").value = button.dataset.name;
        document.getElementById("facilityType").value = button.dataset.type;
        document.getElementById("capacity").value = button.dataset.capacity;
        document.getElementById("availabilityStatus").value = button.dataset.status;
        document.getElementById("description").value = button.dataset.description;

        document.getElementById("modalTitle").innerText = "Edit Facility";
        document.getElementById("modalSubmitBtn").innerText = "Update Facility";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("facilityModal").classList.add("active");
    }

    function closeFacilityModal() {
        document.getElementById("facilityModal").classList.remove("active");
    }

    document.getElementById("facilityForm").addEventListener("submit", function(event) {
        event.preventDefault();

        let formData = new URLSearchParams(new FormData(this));
        let methodName = editMode ? "PUT" : "POST";

        fetch("${pageContext.request.contextPath}/admin/facilities", {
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

    function deleteFacility(id) {
        if (!confirm("Are you sure you want to delete this facility record?")) {
            return;
        }

        fetch("${pageContext.request.contextPath}/admin/facilities?id=" + id, {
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
        let modal = document.getElementById("facilityModal");

        if (event.target === modal) {
            closeFacilityModal();
        }
    }

    searchTable("facilitySearch", "facilityTable");
</script>

</body>
</html>