<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.supermarket.model.CartItem" %>
<!DOCTYPE html>
<html> 
<head>
<meta charset="UTF-8">
<title>Cart</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">

<div class="main">
    <h2>Your Cart</h2>

    <table class="invoice-table">
        <tr>
            <th>Product</th>
            <th>Quantity</th>
            <th>Subtotal</th>
            <th>Action</th>
        </tr>

<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

    if(cart != null && !cart.isEmpty()){
        for(CartItem item : cart){
%>
        <tr>
            <td><%= item.getProduct().getName() %></td>
            <td><%= item.getQuantity() %></td>
            <td>₹ <%= item.getSubtotal() %></td>
            <td>

    <div style="display:flex; gap:10px; justify-content:center; align-items:center;">

        <!-- Decrease -->
        <form action="CartServlet" method="post">
            <input type="hidden" name="id" value="<%= item.getProduct().getId() %>">
            <input type="hidden" name="action" value="decrease">
            <button type="submit" class="small-btn logout-btn">-</button>
        </form>

        <!-- Increase -->
        <form action="CartServlet" method="post">
            <input type="hidden" name="id" value="<%= item.getProduct().getId() %>">
            <input type="hidden" name="action" value="increase">
            <button type="submit" class="small-btn">+</button>
        </form>

    </div>

</td>
        </tr>
<%
        }
    } else {
%>
        <tr>
            <td colspan="4">Cart is empty</td>
        </tr>
<%
    }
%>

    </table>

    <br>
 <div style="margin-top:20px;">

    <form action="CheckoutServlet" method="post" style="display:inline;">
        <button type="submit" class="small-btn">Checkout</button>
    </form>

    &nbsp;&nbsp;
    

</div>
<br>
    <div style="margin-top:25px;">
    <a href="ProductServlet" class="small-btn">Add More Products</a>
    </div>
<br>
    <div style="margin-top:25px;">
        <a href="employeeDashboard.jsp" class="small-btn">
            Back to Dashboard
        </a>
    </div>
</div>

</body>
</html> 