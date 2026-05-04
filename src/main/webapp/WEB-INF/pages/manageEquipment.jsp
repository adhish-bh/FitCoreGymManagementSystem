<%@ page import="java.util.List" %>
<%@ page import="com.fitcore.model.EquipmentModel" %>

<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/dashboard.css?v=20">
<link rel="stylesheet" href="${pageContext.request.contextPath}/CSS/form.css?v=20">

<jsp:include page="header.jsp" />

<div class="dashboard-page">
<section class="hero-section small-hero">
        <div class="hero-content">
            <p class="hero-tag">FITCORE EQUIPMENT MODULE</p>
            <h1>Equipment Management</h1>
            <p class="hero-description">
                Review, add, update, and manage gym equipment, capacity, and availability.
            </p>
        </div>

        <div class="hero-image-card">
            <img src="${pageContext.request.contextPath}/images/equipment.jpg" alt="Equipment">
        </div>
    </section>

    <div class="section-heading action-heading">
    <p class="section-tag">EQUIPMENT RECORDS</p>
        <h2>Available Equipment</h2>
        <button class="open-modal-btn" onclick="openAdd()">+ Add Equipment</button>
    </div>

    <table class="styled-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Type</th>
                <th>Qty</th>
                <th>Condition</th>
                <th>Date</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            List<EquipmentModel> list = (List<EquipmentModel>) request.getAttribute("equipmentList");
            if(list != null){
                for(EquipmentModel e : list){
        %>
        <tr>
            <td><%=e.getEquipmentId()%></td>
            <td><%=e.getEquipmentName()%></td>
            <td><%=e.getEquipmentType()%></td>
            <td><%=e.getQuantity()%></td>
            <td><%=e.getConditionStatus()%></td>
            <td><%=e.getPurchaseDate()%></td>

            <td>
                <button class="table-action-btn"
                    onclick="edit('<%=e.getEquipmentId()%>','<%=e.getEquipmentName()%>','<%=e.getEquipmentType()%>','<%=e.getQuantity()%>','<%=e.getConditionStatus()%>','<%=e.getPurchaseDate()%>')">
                    Edit
                </button>

                <button class="table-delete-btn"
                    onclick="del('<%=e.getEquipmentId()%>')">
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

        <h2 id="title">Add Equipment</h2>

        <form id="form">
            <input type="hidden" id="id">

            <input type="text" id="name" placeholder="Name">
            <input type="text" id="type" placeholder="Type">
            <input type="number" id="qty" placeholder="Quantity">

            <select id="cond">
                <option value="good">Good</option>
                <option value="maintenance">Maintenance</option>
            </select>

            <input type="date" id="date">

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

function edit(id,name,type,qty,cond,date){
    editMode=true;
    document.getElementById("id").value=id;
    document.getElementById("name").value=name;
    document.getElementById("type").value=type;
    document.getElementById("qty").value=qty;
    document.getElementById("cond").value=cond;
    document.getElementById("date").value=date;
    document.getElementById("modal").classList.add("active");
}

function del(id){
    if(!confirm("Delete?")) return;

    fetch("equipment?id="+id,{method:"DELETE"})
    .then(()=>location.reload());
}

document.getElementById("form").addEventListener("submit",function(e){
    e.preventDefault();

    let data=new URLSearchParams();
    data.append("equipmentId",document.getElementById("id").value);
    data.append("equipmentName",document.getElementById("name").value);
    data.append("equipmentType",document.getElementById("type").value);
    data.append("quantity",document.getElementById("qty").value);
    data.append("conditionStatus",document.getElementById("cond").value);
    data.append("purchaseDate",document.getElementById("date").value);

    fetch("equipment",{method: editMode?"PUT":"POST",body:data})
    .then(()=>location.reload());
});
</script>