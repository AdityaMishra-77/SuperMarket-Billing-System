<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Employee Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">

<div class="main">

    <h2>Welcome, ${sessionScope.user.username}</h2>

    <div style="margin-top:30px; display:flex; flex-direction:column; gap:20px; align-items:center;">

        <a href="ProductServlet" class="small-btn">View Products</a>

        <a href="cart.jsp" class="small-btn">View Cart</a>

        <a href="LogoutServlet" class="small-btn">Logout</a>

    </div>

</div>

</body>
</html>