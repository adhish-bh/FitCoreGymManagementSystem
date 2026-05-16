<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.fitcore.model.EquipmentModel" %>
<%@ page import="com.fitcore.dsa.DSAAlgorithms" %>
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
    List<EquipmentModel> originalEquipmentList = (List<EquipmentModel>) request.getAttribute("equipmentList");
    List<EquipmentModel> equipmentList = new ArrayList<EquipmentModel>();

    if (originalEquipmentList != null) {
        equipmentList.addAll(originalEquipmentList);
    }

    String sort = request.getParameter("sort");

    if ("quantity".equals(sort)) {
        DSAAlgorithms.sortEquipmentByQuantity(equipmentList);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Equipment Management - FitCore</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=58">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=57">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE EQUIPMENT MODULE</p>
            <h1>Equipment Management</h1>
            <p class="hero-description">
                Track gym machines, free weights, quantities, condition status, and purchase dates.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment Management">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">EQUIPMENT TOOLS</p>
                <h2>Manage Equipment Records</h2>
                <p>Use quick tools to organize equipment stock and review equipment availability.</p>
            </div>
        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Sort Equipment</span>
                <a href="${pageContext.request.contextPath}/admin/equipment?sort=quantity">Quantity</a>
                <a href="${pageContext.request.contextPath}/admin/equipment">Reset</a>
            </div>

            <% if ("quantity".equals(sort)) { %>
                <div class="tool-result">
                    Equipment records are currently sorted by quantity.
                </div>
            <% } %>

        </div>

    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">EQUIPMENT RECORDS</p>
                <h2>Gym Equipment</h2>
                <p>Search, add, edit, sort, and remove FitCore equipment records.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="equipmentSearch" placeholder="Search equipment...">
            </div>

            <button type="button" class="open-modal-btn" onclick="openAddEquipmentModal()">+ Add Equipment</button>
        </div>

        <div class="table-wrapper">
            <table class="styled-table" id="equipmentTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Equipment Name</th>
                        <th>Equipment Type</th>
                        <th>Quantity</th>
                        <th>Condition</th>
                        <th>Purchase Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (equipmentList != null && !equipmentList.isEmpty()) {
                        for (EquipmentModel equipment : equipmentList) {
                %>
                    <tr>
                        <td><%= equipment.getEquipmentId() %></td>
                        <td><%= safe(equipment.getEquipmentName()) %></td>
                        <td><%= safe(equipment.getEquipmentType()) %></td>
                        <td><%= equipment.getQuantity() %></td>

                        <td>
                            <span class="status-text status-<%= safe(equipment.getConditionStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(equipment.getConditionStatus()) %>
                            </span>
                        </td>

                        <td><%= safe(equipment.getPurchaseDate()) %></td>

                        <td>
                            <div class="action-buttons">
                                <button
                                    type="button"
                                    class="table-action-btn"
                                    data-id="<%= equipment.getEquipmentId() %>"
                                    data-name="<%= safe(equipment.getEquipmentName()) %>"
                                    data-type="<%= safe(equipment.getEquipmentType()) %>"
                                    data-quantity="<%= equipment.getQuantity() %>"
                                    data-condition="<%= safe(equipment.getConditionStatus()) %>"
                                    data-date="<%= safe(equipment.getPurchaseDate()) %>"
                                    onclick="openEditEquipmentModal(this)">
                                    Edit
                                </button>

                                <button
                                    type="button"
                                    class="table-delete-btn"
                                    onclick="deleteEquipment('<%= equipment.getEquipmentId() %>')">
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
                        <td colspan="7">No equipment records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<div id="equipmentModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Add Equipment</h2>
            <button type="button" class="modal-close" onclick="closeEquipmentModal()">&times;</button>
        </div>

        <p id="modalMessage" class="modal-message"></p>

        <form id="equipmentForm">
            <input type="hidden" id="equipmentId" name="equipmentId">

            <input type="text" id="equipmentName" name="equipmentName" placeholder="Equipment Name" required>

            <input type="text" id="equipmentType" name="equipmentType" placeholder="Equipment Type" required>

            <input type="number" id="quantity" name="quantity" placeholder="Quantity" min="1" required>

            <select id="conditionStatus" name="conditionStatus" required>
                <option value="">Select Condition</option>
                <option value="good">Good</option>
                <option value="maintenance">Maintenance</option>
            </select>

            <input type="date" id="purchaseDate" name="purchaseDate" required>

            <button type="submit" id="modalSubmitBtn">Add Equipment</button>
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

    function openAddEquipmentModal() {
        editMode = false;

        document.getElementById("equipmentForm").reset();
        document.getElementById("equipmentId").value = "";
        document.getElementById("modalTitle").innerText = "Add Equipment";
        document.getElementById("modalSubmitBtn").innerText = "Add Equipment";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("equipmentModal").classList.add("active");
    }

    function openEditEquipmentModal(button) {
        editMode = true;

        document.getElementById("equipmentId").value = button.dataset.id;
        document.getElementById("equipmentName").value = button.dataset.name;
        document.getElementById("equipmentType").value = button.dataset.type;
        document.getElementById("quantity").value = button.dataset.quantity;
        document.getElementById("conditionStatus").value = button.dataset.condition;
        document.getElementById("purchaseDate").value = button.dataset.date;

        document.getElementById("modalTitle").innerText = "Edit Equipment";
        document.getElementById("modalSubmitBtn").innerText = "Update Equipment";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("equipmentModal").classList.add("active");
    }

    function closeEquipmentModal() {
        document.getElementById("equipmentModal").classList.remove("active");
    }

    document.getElementById("equipmentForm").addEventListener("submit", function(event) {
        event.preventDefault();

        let formData = new URLSearchParams(new FormData(this));
        let methodName = editMode ? "PUT" : "POST";

        fetch("${pageContext.request.contextPath}/admin/equipment", {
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

    function deleteEquipment(id) {
        if (!confirm("Are you sure you want to delete this equipment record?")) {
            return;
        }

        fetch("${pageContext.request.contextPath}/admin/equipment?id=" + id, {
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
        let modal = document.getElementById("equipmentModal");

        if (event.target === modal) {
            closeEquipmentModal();
        }
    }

    searchTable("equipmentSearch", "equipmentTable");
</script>

</body>
</html>