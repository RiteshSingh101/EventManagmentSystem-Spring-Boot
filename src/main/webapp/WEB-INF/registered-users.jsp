<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registered Users</title>

<style>

*{
	margin:0;
	padding:0;
	box-sizing:border-box;
	font-family:Arial, Helvetica, sans-serif;
}

body{
	background:#f4f4f4;
}

.container{
	width:900px;
	margin:40px auto;
	background:white;
	padding:30px;
	border-radius:10px;
	box-shadow:0 0 10px gray;
}

h2{
	text-align:center;
	margin-bottom:25px;
}

table{
	width:100%;
	border-collapse:collapse;
}

table th{
	background:#0d6efd;
	color:white;
	padding:12px;
}

table td{
	padding:12px;
	text-align:center;
	border:1px solid #ddd;
}

.buttons{
	margin-top:30px;
	text-align:center;
}

.back{
	text-decoration:none;
	background:#0d6efd;
	color:white;
	padding:10px 25px;
	border-radius:5px;
	margin-right:15px;
}

.back:hover{
	background:#0b5ed7;
}

.logout{
	text-decoration:none;
	background:red;
	color:white;
	padding:10px 25px;
	border-radius:5px;
}

.logout:hover{
	background:darkred;
}

</style>

</head>
<body>

<div class="container">

<h2>Registered Users</h2>

<table>

<tr>
	<th>User ID</th>
	<th>Name</th>
	<th>Email</th>
	<th>Role</th>
</tr>

<c:forEach items="${users}" var="user">

<tr>

<td>${user.id}</td>
<td>${user.name}</td>
<td>${user.email}</td>
<td>${user.role}</td>

</tr>

</c:forEach>

</table>

<div class="buttons">

<a href="user-dashboard" class="back">
Back
</a>

<a href="logout" class="logout">
Logout
</a>

</div>

</div>

</body>
</html>