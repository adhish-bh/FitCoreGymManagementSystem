<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.MerchandiseModel" %>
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

    public String getMerchandiseImage(String itemName) {
        if (itemName == null) {
            return "merchandise-default.jpg";
        }

        String name = itemName.toLowerCase().trim();

        if (name.equals("fitcore t-shirt") || name.equals("fitcore tshirt")) {
            return "fitcore-tshirt.jpg";
        }

        if (name.equals("fitcore hoodie")) {
            return "fitcore-hoodie.jpg";
        }

        if (name.equals("gym gloves")) {
            return "gym-gloves.jpg";
        }

        if (name.equals("protein shaker")) {
            return "protein-shaker.jpg";
        }

        if (name.equals("lifting belt")) {
            return "lifting-belt.jpg";
        }

        return "merchandise-default.jpg";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Merchandise - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=60">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE MERCHANDISE</p>
            <h1>Gear for the Grind</h1>
            <p class="hero-description">
                Explore FitCore apparel, gym accessories, lifting essentials, and training merchandise.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/merchandise/fitcore-hoodie.jpg" alt="FitCore Merchandise">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">MERCHANDISE DIRECTORY</p>
                <h2>Available Merchandise</h2>
                <p>View product category, price, stock quantity, size, and availability.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="merchandiseSearch" placeholder="Search merchandise...">
            </div>
        </div>

        <div class="module-grid" id="merchandiseGrid">

            <%
                List<MerchandiseModel> merchandiseList =
                    (List<MerchandiseModel>) request.getAttribute("merchandiseList");

                if (merchandiseList != null && !merchandiseList.isEmpty()) {
                    for (MerchandiseModel merchandise : merchandiseList) {
            %>

                <div class="module-card searchable-card">
                    <img
                        src="${pageContext.request.contextPath}/images/merchandise/<%= getMerchandiseImage(merchandise.getItemName()) %>"
                        alt="<%= safe(merchandise.getItemName()) %>">

                    <div class="module-card-content">
                        <h3><%= safe(merchandise.getItemName()) %></h3>

                        <p>
                            <strong>Category:</strong>
                            <%= safe(merchandise.getCategory()) %>
                        </p>

                        <p>
                            <strong>Price:</strong>
                            Rs. <%= merchandise.getPrice() %>
                        </p>

                        <p>
                            <strong>Stock:</strong>
                            <%= merchandise.getStockQuantity() %>
                        </p>

                        <p>
                            <strong>Size:</strong>
                            <%= safe(merchandise.getSize()) %>
                        </p>

                        <p>
                            <strong>Status:</strong>
                            <span class="status-text status-<%= safe(merchandise.getStatus()).toLowerCase().replace(" ", "-").replace("_", "-") %>">
                                <%= safe(merchandise.getStatus()).replace("_", " ") %>
                            </span>
                        </p>
                    </div>
                </div>

            <%
                    }
                } else {
            %>

                <div class="tool-result muted">
                    No merchandise records are currently available.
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

    searchCards("merchandiseSearch", "searchable-card");
</script>

</body>
</html>