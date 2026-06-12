<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Travel Management System</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background:#f2f2f2;
}

.header{
    background:#0077cc;
    color:white;
    padding:20px;
    text-align:center;
}

.container{
    width:80%;
    margin:auto;
    margin-top:40px;
}

.card{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
    text-align:center;
}

.btn{
    display:inline-block;
    padding:12px 20px;
    margin:10px;
    background:#0077cc;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

.btn:hover{
    background:#005fa3;
}

</style>

</head>

<body>

<div class="header">

<h1>Travel Management System</h1>

<p>Explore Amazing Destinations</p>

</div>

<div class="container">

<div class="card">

<h2>Welcome</h2>

<p>Book your dream vacation easily.</p>

<a href="login.jsp" class="btn">Login</a>

<a href="register.jsp" class="btn">Register</a>

</div>

</div>

</body>
</html>