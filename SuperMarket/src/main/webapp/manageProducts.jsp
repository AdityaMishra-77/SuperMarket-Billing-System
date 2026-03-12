<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.supermarket.dao.ProductDAO,com.supermarket.model.Product" %>
<!DOCTYPE html>
<html>
<head>
<title>Manage Products</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="invoice-page">

<div class="invoice-container">

    <!-- ================= ADD PRODUCT ================= -->

    <h1 style="text-align:center;">Add Product</h1>

    <form action="AdminProductServlet" method="post"
          style="display:flex;
                 flex-direction:column;
                 gap:18px;
                 align-items:center;
                 margin:40px 0;">

        <input type="hidden" name="action" value="add">

        <!-- SAME SIZE AS MANAGE EMPLOYEE -->
        <input type="text" name="name" placeholder="Product Name" required
               style="width:100%;max-width:400px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">

        <input type="number" step="0.01" name="price" placeholder="Price" required
               style="width:100%;max-width:400px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">

        <input type="number" name="quantity" placeholder="Quantity" required
               style="width:100%;max-width:400px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">

        <button type="submit" class="small-btn">
            Add Product
        </button>

    </form>

    <!-- ================= ALL PRODUCTS ================= -->

    <h1 style="text-align:left;margin:30px 0 10px 0;">All Products</h1>

<%
    ProductDAO dao = new ProductDAO();
    List<Product> list = dao.getAllProducts();
%>

    <table class="invoice-table" style="margin-top:30px;">
        <tr>
            <th>Name</th>
            <th>Price (₹)</th>
            <th>Stock</th>
            <th>Actions</th>
        </tr>

<%
    for(Product p : list){
%>
        <tr>
            <form action="AdminProductServlet" method="post">
                <td>
                    <input type="text" name="name"
                           value="<%= p.getName() %>" required
                           style="width:100%;max-width:200px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">
                </td>

                <td>
                    <input type="number" step="0.01" name="price"
                           value="<%= p.getPrice() %>" required
                           style="width:100%;max-width:150px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">
                </td>

                <td>
                    <input type="number" name="quantity"
                           value="<%= p.getQuantity() %>" required
                           style="width:100%;max-width:150px;padding:12px;font-size:16px;border-radius:6px;border:1px solid #ccc;">
                </td>

                <td style="display:flex; gap:10px; justify-content:center; align-items:center;">

                    <input type="hidden" name="id" value="<%= p.getId() %>">

                    <button type="submit"
                            name="action"
                            value="update"
                            class="small-btn">
                        Update
                    </button>

                    <button type="submit"
                            name="action"
                            value="delete"
                            class="small-btn logout-btn">
                        Delete
                    </button>

                </td>
            </form>
        </tr>
<%
    }
%>
    </table>

    <br>
    <div style="text-align:center;margin-top:30px;">
        <a href="adminDashboard.jsp" class="small-btn">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>