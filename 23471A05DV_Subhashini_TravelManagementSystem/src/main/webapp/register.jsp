<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>User Registration</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, sans-serif;
    background:linear-gradient(to right,#0077cc,#00c6ff);
}

.container{
    width:400px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 15px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:#0077cc;
    margin-bottom:25px;
}

.input-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
}

input, textarea{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:14px;
}

textarea{
    resize:none;
    height:70px;
}

.btn{
    width:100%;
    padding:12px;
    background:#0077cc;
    border:none;
    color:white;
    font-size:16px;
    border-radius:5px;
    cursor:pointer;
}

.btn:hover{
    background:#005fa3;
}

.login-link{
    text-align:center;
    margin-top:15px;
}

.login-link a{
    color:#0077cc;
    text-decoration:none;
}

.error{
    color:red;
    text-align:center;
    margin-bottom:15px;
}

.success{
    color:green;
    text-align:center;
    margin-bottom:15px;
}

</style>

</head>

<body>

<div class="container">

<h2>Create Account</h2>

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

<form action="RegisterServlet" method="post">

<div class="input-group">

<label>Full Name</label>

<input type="text"
name="fullName"
placeholder="Enter Full Name"
required>

</div>

<div class="input-group">

<label>Username</label>

<input type="text"
name="username"
placeholder="Enter Username"
required>

</div>

<div class="input-group">

<label>Email</label>

<input type="email"
name="email"
placeholder="Enter Email"
required>

</div>

<div class="input-group">

<label>Password</label>

<input type="password"
name="password"
placeholder="Enter Password"
required>

</div>

<div class="input-group">

<label>Phone</label>

<input type="text"
name="phone"
placeholder="Enter Phone Number"
required>

</div>

<div class="input-group">

<label>Address</label>

<textarea
name="address"
placeholder="Enter Address"
required></textarea>

</div>

<button type="submit" class="btn">
Register
</button>

</form>

<div class="login-link">

Already have an account?

<a href="login.jsp">
Login Here
</a>

</div>

</div>

</body>
</html>