<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.EquipmentModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Equipment Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE EQUIPMENT MODULE</p>
                <h1>Equipment Management</h1>
                <p class="hero-description">Track machines, quantities, conditions, and purchase dates.</p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment">
            </div>
        </section>

        <%
            EquipmentModel editEquipment = (EquipmentModel) request.getAttribute("editEquipment");
        %>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">EQUIPMENT FORM</p>
                <h2><%= editEquipment != null ? "Update Equipment" : "Add Equipment" %></h2>
            </div>

            <div class="form-box">
                <form action="${pageContext.request.contextPath}/admin/equipment" method="post">
                    <input type="hidden" name="equipmentId" value="<%= editEquipment != null ? editEquipment.getEquipmentId() : "" %>">

                    <input type="text" name="equipmentName" placeholder="Equipment Name"
                           value="<%= editEquipment != null ? editEquipment.getEquipmentName() : "" %>" required>

                    <input type="text" name="equipmentType" placeholder="Equipment Type"
                           value="<%= editEquipment != null ? editEquipment.getEquipmentType() : "" %>" required>

                    <input type="number" name="quantity" placeholder="Quantity"
                           value="<%= editEquipment != null ? editEquipment.getQuantity() : "" %>" required>

                    <select name="conditionStatus" required>
                        <option value="">Select Condition</option>
                        <option value="good" <%= editEquipment != null && "good".equals(editEquipment.getConditionStatus()) ? "selected" : "" %>>Good</option>
                        <option value="maintenance" <%= editEquipment != null && "maintenance".equals(editEquipment.getConditionStatus()) ? "selected" : "" %>>Maintenance</option>
                    </select>

                    <input type="date" name="purchaseDate"
                           value="<%= editEquipment != null ? editEquipment.getPurchaseDate() : "" %>" required>

                    <button type="submit"><%= editEquipment != null ? "Update Equipment" : "Add Equipment" %></button>
                </form>
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">EQUIPMENT RECORDS</p>
                <h2>Gym Equipment</h2>
            </div>

            <div class="table-wrapper">
                <table class="styled-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Type</th>
                            <th>Quantity</th>
                            <th>Condition</th>
                            <th>Purchase Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<EquipmentModel> equipmentList = (List<EquipmentModel>) request.getAttribute("equipmentList");
                            if (equipmentList != null && !equipmentList.isEmpty()) {
                                for (EquipmentModel equipment : equipmentList) {
                        %>
                        <tr>
                            <td><%= equipment.getEquipmentId() %></td>
                            <td><%= equipment.getEquipmentName() %></td>
                            <td><%= equipment.getEquipmentType() %></td>
                            <td><%= equipment.getQuantity() %></td>
                            <td><%= equipment.getConditionStatus() %></td>
                            <td><%= equipment.getPurchaseDate() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/equipment?action=edit&id=<%= equipment.getEquipmentId() %>">Edit</a>
                                |
                                <a href="${pageContext.request.contextPath}/admin/equipment?action=delete&id=<%= equipment.getEquipmentId() %>"
                                   onclick="return confirm('Delete this equipment?');">Delete</a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="7" style="text-align:center;">No equipment found.</td>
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