<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">

<div class="main">

    <h2>Supermarket Billing System</h2>

    <form action="LoginServlet" method="post" 
          style="margin-top:30px; display:flex; flex-direction:column; gap:15px;">

        <input type="text" name="username" placeholder="Username" required>

        <input type="password" name="password" placeholder="Password" required>

        <button type="submit" class="small-btn">Login</button>

    </form>

</div>

</body>
</html>