<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.supermarket.model.Product" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <title>Products</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">

<div class="main">
    <h2>Available Products</h2>

    <table class="invoice-table">
        <tr>
            <th>Name</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Action</th>
        </tr>

<%
List<Product> list = (List<Product>) request.getAttribute("productList");

if(list != null){
    for(Product p : list){
%>
        <tr>
            <td><%= p.getName() %></td>
            <td>₹ <%= p.getPrice() %></td>
            <td><%= p.getQuantity() %></td>
            <td>
                <form action="CartServlet" method="post">
                    <input type="hidden" name="id" value="<%= p.getId() %>">
                    <input type="hidden" name="action" value="add">
                    <button type="submit">Add</button>
                </form>
            </td>
        </tr>
<%
    }
}
%>

    </table>

    <br>
    <a href="cart.jsp" class="dash-btn">Go To Cart</a>
    <br>
    <div style="margin-top:25px;">
        <a href="employeeDashboard.jsp" class="small-btn">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>