<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.MerchandiseModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Merchandise - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE MEMBER MERCHANDISE</p>
                <h1>Shop Merchandise</h1>
                <p class="hero-description">
                    Explore available gym clothing, accessories, and branded fitness products from FitCore.
                </p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise">
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">AVAILABLE MERCHANDISE</p>
                <h2>FitCore Products</h2>
            </div>

            <div class="module-grid">
                <%
                    List<MerchandiseModel> merchandiseList = (List<MerchandiseModel>) request.getAttribute("merchandiseList");
                    if (merchandiseList != null && !merchandiseList.isEmpty()) {
                        for (MerchandiseModel merchandise : merchandiseList) {
                %>
                <div class="module-card">
                    <img src="${pageContext.request.contextPath}/images/module-merchandise.jpg" alt="Merchandise">
                    <div class="module-card-content">
                        <h3><%= merchandise.getItemName() %></h3>
                        <p><strong>Category:</strong> <%= merchandise.getCategory() %></p>
                        <p><strong>Price:</strong> Rs. <%= merchandise.getPrice() %></p>
                        <p><strong>Stock:</strong> <%= merchandise.getStockQuantity() %></p>
                        <p><strong>Size:</strong> <%= merchandise.getSize() %></p>
                        <p><strong>Status:</strong> <%= merchandise.getStatus() %></p>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <p>No merchandise available.</p>
                <%
                    }
                %>
            </div>
        </section>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>