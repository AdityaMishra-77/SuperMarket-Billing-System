<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">

<div class="main">

    <h2>Welcome, ${sessionScope.user.username}</h2>

    <div style="margin-top:30px; display:flex; flex-direction:column; gap:20px; align-items:center;">

        <a href="manageProducts.jsp" class="small-btn">Manage Products</a>

        <a href="manageEmployees.jsp" class="small-btn">Manage Employees</a>

        <a href="SalesReportServlet" class="small-btn">View Sales Report</a>

        <a href="LogoutServlet" class="small-btn logout-btn">Logout</a>

    </div>

</div>

</body>
</html>