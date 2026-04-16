<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.MerchandiseModel" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Merchandise Management - FitCore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="dashboard-page">
        <section class="hero-section small-hero">
            <div class="hero-content">
                <p class="hero-tag">FITCORE MERCHANDISE MODULE</p>
                <h1>Merchandise Management</h1>
                <p class="hero-description">Manage apparel, accessories, size, stock, and status.</p>
            </div>
            <div class="hero-image-card">
                <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise">
            </div>
        </section>

        <%
            MerchandiseModel editMerchandise = (MerchandiseModel) request.getAttribute("editMerchandise");
        %>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">MERCHANDISE FORM</p>
                <h2><%= editMerchandise != null ? "Update Merchandise" : "Add Merchandise" %></h2>
            </div>

            <div class="form-box">
                <form action="${pageContext.request.contextPath}/admin/merchandise" method="post">
                    <input type="hidden" name="merchandiseId" value="<%= editMerchandise != null ? editMerchandise.getMerchandiseId() : "" %>">

                    <input type="text" name="itemName" placeholder="Item Name"
                           value="<%= editMerchandise != null ? editMerchandise.getItemName() : "" %>" required>

                    <input type="text" name="category" placeholder="Category"
                           value="<%= editMerchandise != null ? editMerchandise.getCategory() : "" %>" required>

                    <input type="number" step="0.01" name="price" placeholder="Price"
                           value="<%= editMerchandise != null ? editMerchandise.getPrice() : "" %>" required>

                    <input type="number" name="stockQuantity" placeholder="Stock Quantity"
                           value="<%= editMerchandise != null ? editMerchandise.getStockQuantity() : "" %>" required>

                    <input type="text" name="size" placeholder="Size"
                           value="<%= editMerchandise != null ? editMerchandise.getSize() : "" %>" required>

                    <select name="status" required>
                        <option value="">Select Status</option>
                        <option value="available" <%= editMerchandise != null && "available".equals(editMerchandise.getStatus()) ? "selected" : "" %>>Available</option>
                        <option value="out_of_stock" <%= editMerchandise != null && "out_of_stock".equals(editMerchandise.getStatus()) ? "selected" : "" %>>Out of Stock</option>
                    </select>

                    <button type="submit"><%= editMerchandise != null ? "Update Merchandise" : "Add Merchandise" %></button>
                </form>
            </div>
        </section>

        <section class="module-section">
            <div class="section-heading">
                <p class="section-tag">MERCHANDISE RECORDS</p>
                <h2>Gym Merchandise</h2>
            </div>

            <div class="table-wrapper">
                <table class="styled-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Item Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th>Size</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<MerchandiseModel> merchandiseList = (List<MerchandiseModel>) request.getAttribute("merchandiseList");
                            if (merchandiseList != null && !merchandiseList.isEmpty()) {
                                for (MerchandiseModel merchandise : merchandiseList) {
                        %>
                        <tr>
                            <td><%= merchandise.getMerchandiseId() %></td>
                            <td><%= merchandise.getItemName() %></td>
                            <td><%= merchandise.getCategory() %></td>
                            <td><%= merchandise.getPrice() %></td>
                            <td><%= merchandise.getStockQuantity() %></td>
                            <td><%= merchandise.getSize() %></td>
                            <td><%= merchandise.getStatus() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/merchandise?action=edit&id=<%= merchandise.getMerchandiseId() %>">Edit</a>
                                |
                                <a href="${pageContext.request.contextPath}/admin/merchandise?action=delete&id=<%= merchandise.getMerchandiseId() %>"
                                   onclick="return confirm('Delete this merchandise item?');">Delete</a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="8" style="text-align:center;">No merchandise found.</td>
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