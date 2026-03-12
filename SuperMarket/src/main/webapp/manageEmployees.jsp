<%@ page import="java.util.*,com.supermarket.dao.UserDAO,com.supermarket.model.User" %>
<!DOCTYPE html>
<html>
<head>
<title>Manage Employees</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body class="center-page">
<div class="main">

<h2>Add Employee</h2>

<form action="EmployeeServlet" method="post">
    <input type="hidden" name="action" value="add">
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit" class="small-btn">Add Employee</button>
</form>

<hr><br>

<h2>Existing Employees</h2>

<table class="invoice-table">
<tr>
    <th>Username</th>
    <th>Delete</th>
</tr>

<%
UserDAO dao = new UserDAO();
List<User> employees = dao.getAllEmployees();

for(User u : employees){
%>

<tr>
    <td><%= u.getUsername() %></td>
    <td>
        <form action="EmployeeServlet" method="post">
            <input type="hidden" name="id" value="<%= u.getId() %>">
            <input type="hidden" name="action" value="delete">
            <button type="submit" class="small-btn logout-btn">Delete</button>
        </form>
    </td>
</tr>

<% } %>
</table>

<br>
<a href="adminDashboard.jsp" class="small-btn">Back</a>

</div>
</body>
</html>