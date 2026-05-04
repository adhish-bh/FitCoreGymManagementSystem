<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.MerchandiseModel" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=20">
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=20">

<jsp:include page="header.jsp" />

<div class="dashboard-page">

<section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE MERCHANDISE MODULE</p>
            <h1>Merchandise Management</h1>
            <p class="hero-description">
                Review, add, update, and manage gym merchandise, capacity, and availability.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/merchandise.jpg" alt="Merchandise">
        </div>
    </section>

    <div class="section-heading action-heading">
    <p class="section-tag">MERCHANDISE RECORDS</p>
        <h2>Available Merchandise</h2>
        <button class="open-modal-btn" onclick="openAdd()">+ Add Item</button>
    </div>

    <table class="styled-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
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
            List<MerchandiseModel> list = (List<MerchandiseModel>) request.getAttribute("merchandiseList");
            if(list != null){
                for(MerchandiseModel m : list){
        %>
        <tr>
            <td><%=m.getMerchandiseId()%></td>
            <td><%=m.getItemName()%></td>
            <td><%=m.getCategory()%></td>
            <td><%=m.getPrice()%></td>
            <td><%=m.getStockQuantity()%></td>
            <td><%=m.getSize()%></td>
            <td><%=m.getStatus()%></td>

            <td>
                <button class="table-action-btn"
                    onclick="edit('<%=m.getMerchandiseId()%>','<%=m.getItemName()%>','<%=m.getCategory()%>','<%=m.getPrice()%>','<%=m.getStockQuantity()%>','<%=m.getSize()%>','<%=m.getStatus()%>')">
                    Edit
                </button>

                <button class="table-delete-btn"
                    onclick="del('<%=m.getMerchandiseId()%>')">
                    Delete
                </button>
            </td>
        </tr>
        <% } } %>
        </tbody>
    </table>

</div>

<!-- MODAL -->
<div id="modal" class="modal-overlay">
    <div class="modal-box">

        <h2>Add Item</h2>

        <form id="form">
            <input type="hidden" id="id">

            <input type="text" id="name" placeholder="Item Name">
            <input type="text" id="cat" placeholder="Category">
            <input type="number" id="price" placeholder="Price">
            <input type="number" id="stock" placeholder="Stock">
            <input type="text" id="size" placeholder="Size">

            <select id="status">
                <option value="available">Available</option>
                <option value="out_of_stock">Out of Stock</option>
            </select>

            <button type="submit">Save</button>
        </form>

    </div>
</div>

<jsp:include page="footer.jsp" />

<script>
let editMode=false;

function openAdd(){
    editMode=false;
    document.getElementById("form").reset();
    document.getElementById("modal").classList.add("active");
}

function edit(id,name,cat,price,stock,size,status){
    editMode=true;

    document.getElementById("id").value=id;
    document.getElementById("name").value=name;
    document.getElementById("cat").value=cat;
    document.getElementById("price").value=price;
    document.getElementById("stock").value=stock;
    document.getElementById("size").value=size;
    document.getElementById("status").value=status;

    document.getElementById("modal").classList.add("active");
}

function del(id){
    if(!confirm("Delete item?")) return;

    fetch("merchandise?id="+id,{method:"DELETE"})
    .then(()=>location.reload());
}

document.getElementById("form").addEventListener("submit",function(e){
    e.preventDefault();

    let data=new URLSearchParams();

    data.append("merchandiseId",document.getElementById("id").value);
    data.append("itemName",document.getElementById("name").value);
    data.append("category",document.getElementById("cat").value);
    data.append("price",document.getElementById("price").value);
    data.append("stockQuantity",document.getElementById("stock").value);
    data.append("size",document.getElementById("size").value);
    data.append("status",document.getElementById("status").value);

    fetch("merchandise",{method: editMode?"PUT":"POST",body:data})
    .then(()=>location.reload());
});
</script>