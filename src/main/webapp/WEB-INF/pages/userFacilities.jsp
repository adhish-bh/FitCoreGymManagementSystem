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

    public String getFacilityImage(String facilityName) {
        if (facilityName == null) {
            return "facility-default.jpg";
        }

        String name = facilityName.toLowerCase().trim();

        if (name.equals("main weight zone")) {
            return "main-weight-zone.jpg";
        }

        if (name.equals("cardio room")) {
            return "cardio-room.jpg";
        }

        if (name.equals("yoga studio")) {
            return "yoga-studio.jpg";
        }

        if (name.equals("boxing corner")) {
            return "boxing-corner.jpg";
        }

        if (name.equals("locker room")) {
            return "locker-room.jpg";
        }

        return "facility-default.jpg";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Facilities - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=60">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE FACILITIES</p>
            <h1>Spaces Built for Training</h1>
            <p class="hero-description">
                Explore FitCore training zones, cardio rooms, strength areas, boxing spaces, and member facilities.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/facilities/main-weight-zone.jpg" alt="FitCore Facilities">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">FACILITY DIRECTORY</p>
                <h2>Available Facilities</h2>
                <p>View gym spaces, capacity, availability, and descriptions.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="facilitySearch" placeholder="Search facilities...">
            </div>
        </div>

        <div class="module-grid" id="facilityGrid">

            <%
                List<FacilityModel> facilityList = (List<FacilityModel>) request.getAttribute("facilityList");

                if (facilityList != null && !facilityList.isEmpty()) {
                    for (FacilityModel facility : facilityList) {
            %>

                <div class="module-card searchable-card">
                    <img
                        src="${pageContext.request.contextPath}/images/facilities/<%= getFacilityImage(facility.getFacilityName()) %>"
                        alt="<%= safe(facility.getFacilityName()) %>">

                    <div class="module-card-content">
                        <h3><%= safe(facility.getFacilityName()) %></h3>

                        <p>
                            <strong>Type:</strong>
                            <%= safe(facility.getFacilityType()) %>
                        </p>

                        <p>
                            <strong>Capacity:</strong>
                            <%= facility.getCapacity() %>
                        </p>

                        <p>
                            <strong>Status:</strong>
                            <span class="status-text status-<%= safe(facility.getAvailabilityStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(facility.getAvailabilityStatus()) %>
                            </span>
                        </p>

                        <p><%= safe(facility.getDescription()) %></p>
                    </div>
                </div>

            <%
                    }
                } else {
            %>

                <div class="tool-result muted">
                    No facilities are currently available.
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

    searchCards("facilitySearch", "searchable-card");
</script>

</body>
</html>