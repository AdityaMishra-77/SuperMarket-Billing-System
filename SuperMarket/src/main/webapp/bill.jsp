<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.supermarket.model.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Invoice</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body class="center-page">


<div class="main">

    <h2>Invoice Summary</h2>

    <table class="invoice-table">
        <tr>
            <th>Product</th>
            <th>Price (₹)</th>
            <th>Qty</th>
            <th>Total (₹)</th>
        </tr>

<%
    List<CartItem> cart = (List<CartItem>) request.getAttribute("cartData");

    double subtotal = 0;

    if(cart != null){
        for(CartItem item : cart){
            subtotal += item.getSubtotal();
%>
        <tr>
            <td><%= item.getProduct().getName() %></td>
            <td><%= item.getProduct().getPrice() %></td>
            <td><%= item.getQuantity() %></td>
            <td><%= item.getSubtotal() %></td>
        </tr>
<%
        }
    }

    double cgst = subtotal * 0.09;
    double sgst = subtotal * 0.09;
    double grandTotal = subtotal + cgst + sgst;
%>

    </table>

    <div class="invoice-totals">
        <p>Subtotal: ₹ <%= String.format("%.2f", subtotal) %></p>
        <p>CGST (9%): ₹ <%= String.format("%.2f", cgst) %></p>
        <p>SGST (9%): ₹ <%= String.format("%.2f", sgst) %></p>
        <h3>Grand Total: ₹ <%= String.format("%.2f", grandTotal) %></h3>
    </div>
<br><br>

<a href="DownloadInvoiceServlet" class="small-btn">
    Download Invoice (PDF)
</a>
    <div class="btn-area">
        <a href="employeeDashboard.jsp" class="small-btn">Back to Dashboard</a>
    </div>

</div>

</body>
</html>