<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Report</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="invoice-page">

<div class="invoice-container">

    <h1>Sales Report</h1>

    <table class="invoice-table">
        <tr>
            <th>Employee</th>
            <th>Total Bills</th>
            <th>Total Sales (₹)</th>
        </tr>

<%
List<Map<String,Object>> report =
    (List<Map<String,Object>>) request.getAttribute("report");

if(report != null){
    for(Map<String,Object> row : report){
%>
        <tr>
            <td><%= row.get("username") %></td>
            <td><%= row.get("totalBills") %></td>
            <td>&#8377; <%= row.get("totalSales") %></td>
        </tr>
<%
    }
}
%>
    </table>

    <div class="invoice-totals">
        <p><b>Total Bills:</b> ${totalBills}</p>
        <p><b>Total Sales:</b> ₹ ${totalSales}</p>

        <h3>🏆 Highest Sales: ${topEmployee}</h3>
        <h3>📉 Lowest Sales: ${lowEmployee}</h3>
    </div>

    <br>

    <a href="adminDashboard.jsp" class="small-btn">
        Back to Dashboard
    </a>

</div>

</body>
</html>