<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Events</title>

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

button{
	background:#198754;
	color:white;
	border:none;
	padding:8px 15px;
	border-radius:5px;
	cursor:pointer;
}

button:hover{
	background:#157347;
}

.viewBtn{
	text-decoration:none;
	background:#0d6efd;
	color:white;
	padding:8px 15px;
	border-radius:5px;
}

.viewBtn:hover{
	background:#0b5ed7;
}

.buttons{
	display:flex;
	justify-content:center;
	gap:20px;
	margin-top:30px;
}

.logout{
	text-decoration:none;
	background:red;
	color:white;
	padding:10px 25px;
	border-radius:5px;
}

.back{
	text-decoration:none;
	background:#0d6efd;
	color:white;
	padding:10px 25px;
	border-radius:5px;
}

.back:hover{
	background:#0b5ed7;
}

.logout:hover{
	background:darkred;
}

.msg{
	text-align:center;
	color:green;
	margin-top:20px;
}

</style>

</head>
<body>

<div class="container">

<h2>Available Events</h2>

<table>

<tr>
	<th>Event Name</th>
	<th>Date</th>
	<th>Location</th>
	<th>Details</th>
	<th>Action</th>
</tr>

<c:forEach items="${events}" var="event">

<tr>

	<td>${event.eventName}</td>
	<td>${event.eventDate}</td>
	<td>${event.location}</td>
	<td>${event.details}</td>

	<td>

	<c:choose>

	<c:when test="${sessionScope.user.role == 'USER'}">

	<form action="book" method="post">

	<input type="hidden" name="eventId" value="${event.id}">
	<input type="hidden" name="userId" value="${sessionScope.user.id}">

	<button type="submit">
	Book Now
	</button>

	</form>

	</c:when>

	<c:otherwise>

	<a class="viewBtn"
	   href="registeredUsers?eventId=${event.id}">
	View Users
	</a>

	</c:otherwise>

	</c:choose>

	</td>
</tr>

</c:forEach>

</table>

<h3 class="msg">${msg}</h3>

<div class="buttons">

	<a href="admin-dashboard" class="back">
		Back
	</a>

	<a href="logout" class="logout">
		Logout
	</a>

</div>

</div>

</body>
</html>