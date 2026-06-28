<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Event</title>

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

    width:500px;

    margin:50px auto;

    background:white;

    padding:30px;

    border-radius:10px;

    box-shadow:0px 0px 10px gray;
}

h2{

    text-align:center;

    margin-bottom:25px;
}

label{

    display:block;

    margin-top:15px;

    margin-bottom:5px;

    font-weight:bold;
}

input,textarea{

    width:100%;

    padding:10px;

    border:1px solid #ccc;

    border-radius:5px;

    font-size:15px;
}

textarea{

    resize:none;

    height:120px;
}

button{

    width:100%;

    margin-top:25px;

    padding:12px;

    border:none;

    background:#0d6efd;

    color:white;

    font-size:16px;

    border-radius:5px;

    cursor:pointer;
}

button:hover{

    background:#0b5ed7;
}

.back{

    display:block;

    text-align:center;

    margin-top:20px;

    text-decoration:none;
}

.msg{

    text-align:center;

    color:green;

    margin-top:15px;
}

</style>

</head>
<body>

<div class="container">

<h2>Create New Event</h2>

<form action="createEvent" method="post">

<label>Event Name</label>
<input type="text"
       name="eventName"
       placeholder="Enter Event Name"
       required>

<label>Event Date</label>
<input type="date"
       name="eventDate"
       required>

<label>Event Location</label>
<input type="text"
       name="location"
       placeholder="Enter Location"
       required>

<label>Event Details</label>
<textarea
          name="details"
          placeholder="Enter Event Details"
          required></textarea>

<button type="submit">
Create Event
</button>

</form>

<h3 class="msg">${msg}</h3>

<a href="admin-dashboard" class="back">
Back to Dashboard
</a>

</div>

</body>
</html>