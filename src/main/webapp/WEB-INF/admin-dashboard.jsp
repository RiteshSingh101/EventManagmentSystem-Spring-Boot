<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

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
    width:800px;
    margin:40px auto;
}

.card{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
}

h2{
    text-align:center;
    margin-bottom:30px;
}

.menu{
    display:flex;
    justify-content:space-around;
    margin-top:20px;
}

.menu a{

    text-decoration:none;
    background:#198754;
    color:white;
    padding:15px 30px;
    border-radius:5px;
}

.menu a:hover{

    background:#157347;
}

.logout{

    display:block;
    width:150px;
    margin:40px auto;
    text-align:center;

    text-decoration:none;

    background:red;

    color:white;

    padding:12px;

    border-radius:5px;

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

<h2>Admin Dashboard</h2>

<div class="menu">

<a href="createEvent">Create Event</a>

<a href="events">View Events</a>



</div>

<a href="logout" class="logout">Logout</a>


</div>

</div>

</body>
</html>