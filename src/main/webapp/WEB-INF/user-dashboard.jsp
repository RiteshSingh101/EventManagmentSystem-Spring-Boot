<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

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

.header{
	background:#0d6efd;
	color:white;
	padding:20px;
	text-align:center;
}

.container{
	width:700px;
	margin:50px auto;
}

.card{
	background:white;
	padding:40px;
	border-radius:10px;
	box-shadow:0 0 10px gray;
	text-align:center;
}

h2{
	margin-bottom:20px;
}

p{
	font-size:18px;
	margin-bottom:30px;
}

a{
	text-decoration:none;
}

.btn{

	display:inline-block;

	width:220px;

	padding:15px;

	margin:10px;

	border-radius:5px;

	color:white;

	font-size:16px;

	text-align:center;
}

.events{

	background:#198754;
}

.events:hover{

	background:#157347;
}

.logout{

	background:red;
}

.logout:hover{

	background:darkred;
}

</style>

</head>
<body>

<div class="header">

<h1>Event Management System</h1>

</div>

<div class="container">

<div class="card">

<h2>Welcome ${sessionScope.user.name}</h2>

<p>Select an option below.</p>

<a href="events" class="btn events">

View Available Events

</a>

<br>

<a href="logout" class="btn logout">

Logout

</a>

</div>

</div>

</body>
</html>