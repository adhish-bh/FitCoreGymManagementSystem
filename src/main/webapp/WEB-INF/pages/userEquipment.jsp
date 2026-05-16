<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.EquipmentModel" %>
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

    public String getEquipmentImage(String equipmentName) {
        if (equipmentName == null) {
            return "equipment-default.jpg";
        }

        String name = equipmentName.toLowerCase().trim();

        if (name.equals("dumbbell set")) {
            return "dumbbell-set.jpg";
        }

        if (name.equals("barbell rod")) {
            return "barbell-rod.jpg";
        }

        if (name.equals("weight plates")) {
            return "weight-plates.jpg";
        }

        if (name.equals("hack squat machine")) {
            return "hack-squat-machine.jpg";
        }

        if (name.equals("cable machine")) {
            return "cable-machine.jpg";
        }

        if (name.equals("treadmill")) {
            return "treadmill.jpg";
        }

        return "equipment-default.jpg";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Equipment - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=60">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE EQUIPMENT</p>
            <h1>Tools Built for Strength</h1>
            <p class="hero-description">
                Explore FitCore gym equipment, from free weights and machines to cardio tools and training essentials.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/equipment/dumbbell-set.jpg" alt="FitCore Equipment">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">EQUIPMENT DIRECTORY</p>
                <h2>Available Equipment</h2>
                <p>View equipment type, quantity, condition, and purchase information.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="equipmentSearch" placeholder="Search equipment...">
            </div>
        </div>

        <div class="module-grid" id="equipmentGrid">

            <%
                List<EquipmentModel> equipmentList = (List<EquipmentModel>) request.getAttribute("equipmentList");

                if (equipmentList != null && !equipmentList.isEmpty()) {
                    for (EquipmentModel equipment : equipmentList) {
            %>

                <div class="module-card searchable-card">
                    <img
                        src="${pageContext.request.contextPath}/images/equipment/<%= getEquipmentImage(equipment.getEquipmentName()) %>"
                        alt="<%= safe(equipment.getEquipmentName()) %>">

                    <div class="module-card-content">
                        <h3><%= safe(equipment.getEquipmentName()) %></h3>

                        <p>
                            <strong>Type:</strong>
                            <%= safe(equipment.getEquipmentType()) %>
                        </p>

                        <p>
                            <strong>Quantity:</strong>
                            <%= equipment.getQuantity() %>
                        </p>

                        <p>
                            <strong>Condition:</strong>
                            <span class="status-text status-<%= safe(equipment.getConditionStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(equipment.getConditionStatus()) %>
                            </span>
                        </p>

                        <p>
                            <strong>Purchase Date:</strong>
                            <%= safe(equipment.getPurchaseDate()) %>
                        </p>
                    </div>
                </div>

            <%
                    }
                } else {
            %>

                <div class="tool-result muted">
                    No equipment records are currently available.
                </div>

            <%
                }
            %>

        </div>

    </section>

</main>

<jsp:include page="footer.jsp" />

<script>
    function searchCards(inputId, cardClass) {
        let input = document.getElementById(inputId);
        let cards = document.getElementsByClassName(cardClass);

        if (!input || !cards) {
            return;
        }

        input.addEventListener("keyup", function () {
            let filter = input.value.toLowerCase();

            for (let i = 0; i < cards.length; i++) {
                let cardText = cards[i].innerText.toLowerCase();

                if (cardText.indexOf(filter) > -1) {
                    cards[i].style.display = "";
                } else {
                    cards[i].style.display = "none";
                }
            }
        });
    }

    searchCards("equipmentSearch", "searchable-card");
</script>

</body>
</html>