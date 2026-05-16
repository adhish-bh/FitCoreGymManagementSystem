<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.fitcore.model.MerchandiseModel" %>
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
    List<MerchandiseModel> originalMerchandiseList =
        (List<MerchandiseModel>) request.getAttribute("merchandiseList");

    List<MerchandiseModel> merchandiseList = new ArrayList<MerchandiseModel>();

    if (originalMerchandiseList != null) {
        merchandiseList.addAll(originalMerchandiseList);
    }

    String sort = request.getParameter("sort");

    if ("price".equals(sort)) {
        DSAAlgorithms.sortMerchandiseByPrice(merchandiseList);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Merchandise Management - FitCore</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=58">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=57">
</head>

<body class="dashboard-gradient-page">

<jsp:include page="header.jsp" />

<main class="dashboard-page">

    <section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE MERCHANDISE MODULE</p>
            <h1>Merchandise Management</h1>
            <p class="hero-description">
                Manage FitCore apparel, accessories, product prices, stock quantity, sizes, and availability status.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise Management">
        </div>
    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">MERCHANDISE TOOLS</p>
                <h2>Manage Merchandise Records</h2>
                <p>Use quick tools to organize merchandise pricing and review store items.</p>
            </div>
        </div>

        <div class="management-tools">

            <div class="tool-group">
                <span>Sort Merchandise</span>
                <a href="${pageContext.request.contextPath}/admin/merchandise?sort=price">Price</a>
                <a href="${pageContext.request.contextPath}/admin/merchandise">Reset</a>
            </div>

            <% if ("price".equals(sort)) { %>
                <div class="tool-result">
                    Merchandise records are currently sorted by price.
                </div>
            <% } %>

        </div>

    </section>

    <section class="module-section">

        <div class="records-topbar">
            <div class="records-title-block">
                <p class="section-tag">MERCHANDISE RECORDS</p>
                <h2>Gym Merchandise</h2>
                <p>Search, add, edit, sort, and remove FitCore merchandise records.</p>
            </div>

            <div class="table-search-box">
                <input type="text" id="merchandiseSearch" placeholder="Search merchandise...">
            </div>

            <button type="button" class="open-modal-btn" onclick="openAddMerchandiseModal()">+ Add Item</button>
        </div>

        <div class="table-wrapper">
            <table class="styled-table" id="merchandiseTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Item Name</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Stock</th>
                        <th>Size</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (merchandiseList != null && !merchandiseList.isEmpty()) {
                        for (MerchandiseModel merchandise : merchandiseList) {
                %>
                    <tr>
                        <td><%= merchandise.getMerchandiseId() %></td>
                        <td><%= safe(merchandise.getItemName()) %></td>
                        <td><%= safe(merchandise.getCategory()) %></td>
                        <td><%= merchandise.getPrice() %></td>
                        <td><%= merchandise.getStockQuantity() %></td>
                        <td><%= safe(merchandise.getSize()) %></td>

                        <td>
                            <span class="status-text status-<%= safe(merchandise.getStatus()).toLowerCase().replace(" ", "-") %>">
                                <%= safe(merchandise.getStatus()) %>
                            </span>
                        </td>

                        <td>
                            <div class="action-buttons">
                                <button
                                    type="button"
                                    class="table-action-btn"
                                    data-id="<%= merchandise.getMerchandiseId() %>"
                                    data-name="<%= safe(merchandise.getItemName()) %>"
                                    data-category="<%= safe(merchandise.getCategory()) %>"
                                    data-price="<%= merchandise.getPrice() %>"
                                    data-stock="<%= merchandise.getStockQuantity() %>"
                                    data-size="<%= safe(merchandise.getSize()) %>"
                                    data-status="<%= safe(merchandise.getStatus()) %>"
                                    onclick="openEditMerchandiseModal(this)">
                                    Edit
                                </button>

                                <button
                                    type="button"
                                    class="table-delete-btn"
                                    onclick="deleteMerchandise('<%= merchandise.getMerchandiseId() %>')">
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
                        <td colspan="8">No merchandise records found.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<div id="merchandiseModal" class="modal-overlay">
    <div class="modal-box">
        <div class="modal-header">
            <h2 id="modalTitle">Add Merchandise</h2>
            <button type="button" class="modal-close" onclick="closeMerchandiseModal()">&times;</button>
        </div>

        <p id="modalMessage" class="modal-message"></p>

        <form id="merchandiseForm">
            <input type="hidden" id="merchandiseId" name="merchandiseId">

            <input type="text" id="itemName" name="itemName" placeholder="Item Name" required>

            <input type="text" id="category" name="category" placeholder="Category" required>

            <input type="number" id="price" name="price" placeholder="Price" min="1" step="0.01" required>

            <input type="number" id="stockQuantity" name="stockQuantity" placeholder="Stock Quantity" min="0" required>

            <input type="text" id="size" name="size" placeholder="Size" required>

            <select id="status" name="status" required>
                <option value="">Select Status</option>
                <option value="available">Available</option>
                <option value="out_of_stock">Out of Stock</option>
            </select>

            <button type="submit" id="modalSubmitBtn">Add Merchandise</button>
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

    function openAddMerchandiseModal() {
        editMode = false;

        document.getElementById("merchandiseForm").reset();
        document.getElementById("merchandiseId").value = "";
        document.getElementById("modalTitle").innerText = "Add Merchandise";
        document.getElementById("modalSubmitBtn").innerText = "Add Merchandise";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("merchandiseModal").classList.add("active");
    }

    function openEditMerchandiseModal(button) {
        editMode = true;

        document.getElementById("merchandiseId").value = button.dataset.id;
        document.getElementById("itemName").value = button.dataset.name;
        document.getElementById("category").value = button.dataset.category;
        document.getElementById("price").value = button.dataset.price;
        document.getElementById("stockQuantity").value = button.dataset.stock;
        document.getElementById("size").value = button.dataset.size;
        document.getElementById("status").value = button.dataset.status;

        document.getElementById("modalTitle").innerText = "Edit Merchandise";
        document.getElementById("modalSubmitBtn").innerText = "Update Merchandise";
        document.getElementById("modalMessage").innerText = "";

        document.getElementById("merchandiseModal").classList.add("active");
    }

    function closeMerchandiseModal() {
        document.getElementById("merchandiseModal").classList.remove("active");
    }

    document.getElementById("merchandiseForm").addEventListener("submit", function(event) {
        event.preventDefault();

        let formData = new URLSearchParams(new FormData(this));
        let methodName = editMode ? "PUT" : "POST";

        fetch("${pageContext.request.contextPath}/admin/merchandise", {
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

    function deleteMerchandise(id) {
        if (!confirm("Are you sure you want to delete this merchandise record?")) {
            return;
        }

        fetch("${pageContext.request.contextPath}/admin/merchandise?id=" + id, {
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
        let modal = document.getElementById("merchandiseModal");

        if (event.target === modal) {
            closeMerchandiseModal();
        }
    }

    searchTable("merchandiseSearch", "merchandiseTable");
</script>

</body>
</html>