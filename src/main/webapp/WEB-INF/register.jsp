<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<style>

	*{
	    margin:0;
	    padding:0;
	    box-sizing:border-box;
	    font-family:Arial, Helvetica, sans-serif;
	}

	body{
	    background:#f4f4f4;
	    display:flex;
	    justify-content:center;
	    align-items:center;
	    height:100vh;
	}

	.container{
	    width:420px;
	    background:#fff;
	    padding:30px;
	    border-radius:10px;
	    box-shadow:0 0 15px rgba(0,0,0,0.2);
	}

	h2{
	    text-align:center;
	    margin-bottom:25px;
	}

	label{
	    display:block;
	    margin-bottom:5px;
	    font-weight:bold;
	}

	input,
	select{
	    width:100%;
	    padding:12px;
	    margin-bottom:18px;
	    border:1px solid #ccc;
	    border-radius:5px;
	    font-size:15px;
	}

	button{
	    width:100%;
	    padding:12px;
	    background:#0d6efd;
	    color:white;
	    border:none;
	    border-radius:5px;
	    font-size:16px;
	    cursor:pointer;
	}

	button:hover{
	    background:#0b5ed7;
	}

	.login-link{
	    text-align:center;
	    margin-top:18px;
	}

	.login-link a{
	    color:#0d6efd;
	    text-decoration:none;
	}

	.login-link a:hover{
	    text-decoration:underline;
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

<h2>User Registration</h2>

<form action="register" method="post">

<label>Name</label>
<input type="text" name="name" placeholder="Enter your name" required>

<label>Email</label>
<input type="email" name="email" placeholder="Enter your email" required>

<label>Password</label>
<input type="password" name="password" placeholder="Enter your password" required>

<label>Role</label>

<select name="role">
    <option value="USER">User</option>
    <option value="ADMIN">Admin</option>
</select>

<button type="submit">Register</button>

</form>

<div class="login-link">
    Already have an account?
    <a href="login">Login Here</a>
</div>

<h3 class="msg">${msg}</h3>

<br>


<h3 style="color:green;text-align:center;">
${msg}
</h3>

</div>

</body>
</html>