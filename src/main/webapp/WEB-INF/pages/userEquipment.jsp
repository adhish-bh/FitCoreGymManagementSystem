<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.EquipmentModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Equipment - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE MEMBER EQUIPMENT</p>
                <h1>View Equipment</h1>
                <p class="hero-description">
                    Browse available gym machines and training equipment currently registered inside FitCore.
                </p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment">
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">AVAILABLE EQUIPMENT</p>
                <h2>Machines and Training Tools</h2>
            </div>

            <div class="module-grid">
                <%
                    List<EquipmentModel> equipmentList = (List<EquipmentModel>) request.getAttribute("equipmentList");
                    if (equipmentList != null && !equipmentList.isEmpty()) {
                        for (EquipmentModel equipment : equipmentList) {
                %>
                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/module-equipment.jpg" alt="Equipment">
                    <div class="module-card-content">
                        <h3><%= equipment.getEquipmentName() %></h3>
                        <p><strong>Type:</strong> <%= equipment.getEquipmentType() %></p>
                        <p><strong>Quantity:</strong> <%= equipment.getQuantity() %></p>
                        <p><strong>Condition:</strong> <%= equipment.getConditionStatus() %></p>
                        <p><strong>Purchase Date:</strong> <%= equipment.getPurchaseDate() %></p>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <p>No equipment available.</p>
                <%
                    }
                %>
            </div>
        </section>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>