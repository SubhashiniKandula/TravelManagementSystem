<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Login - Travel Management</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, sans-serif;
    background:linear-gradient(to right,#1e3c72,#2a5298);
}

.container{
    width:380px;
    margin:80px auto;
    background:white;
    padding:35px;
    border-radius:12px;
    box-shadow:0px 0px 20px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:#1e3c72;
    margin-bottom:30px;
}

.input-group{
    margin-bottom:20px;
}

label{
    display:block;
    margin-bottom:6px;
    font-weight:bold;
    color:#333;
}

input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;
}

input:focus{
    outline:none;
    border:1px solid #1e3c72;
}

.btn{
    width:100%;
    padding:12px;
    background:#1e3c72;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
}

.btn:hover{
    background:#16325c;
}

.register-link{
    text-align:center;
    margin-top:20px;
}

.register-link a{
    text-decoration:none;
    color:#1e3c72;
    font-weight:bold;
}

.error{
    color:red;
    text-align:center;
    margin-bottom:15px;
}

.logo{
    text-align:center;
    font-size:40px;
    margin-bottom:10px;
}

</style>

</head>

<body>

<div class="container">

<div class="logo">
✈️
</div>

<h2>User Login</h2>

<%
String message = (String) request.getAttribute("message");

if(message != null){
%>

<div class="error">
    <%= message %>
</div>

<%
}
%>

<form action="LoginServlet" method="post">

<div class="input-group">

<label>Username</label>

<input type="text"
name="username"
placeholder="Enter Username"
required>

</div>

<div class="input-group">

<label>Password</label>

<input type="password"
name="password"
placeholder="Enter Password"
required>

</div>

<button type="submit" class="btn">
Login
</button>

</form>

<div class="register-link">

Don't have an account?

<a href="register.jsp">
Create Account
</a>

</div>

</div>

</body>
</html>