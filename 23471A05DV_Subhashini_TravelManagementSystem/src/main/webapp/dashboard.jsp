<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.travel.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="com.travel.dao.PackageDAO" %>
<%@ page import="com.travel.model.Package" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Dashboard - Travel Management</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background:#f4f4f4;
}

header{
    background:#0077cc;
    color:white;
    padding:20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

header a{
    color:white;
    text-decoration:none;
    background:red;
    padding:10px 15px;
    border-radius:5px;
}

nav{
    background:#005fa3;
    padding:15px;
    text-align:center;
}

nav a{
    color:white;
    text-decoration:none;
    margin:15px;
    font-weight:bold;
}

.packages-section{
    width:90%;
    margin:auto;
    margin-top:30px;
}

.package-container{
    display:flex;
    flex-wrap:wrap;
    gap:20px;
}

.package-card{
    background:white;
    width:300px;
    padding:20px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
}

.package-card h3{
    color:#0077cc;
}

.book-btn{
    display:inline-block;
    margin-top:10px;
    background:#0077cc;
    color:white;
    padding:10px 15px;
    text-decoration:none;
    border-radius:5px;
}

.book-btn:hover{
    background:#005fa3;
}

</style>

</head>

<body>

<%
User user = (User) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<header>

<h1>Welcome, <%= user.getFullName() %></h1>

<a href="logout.jsp">Logout</a>

</header>

<nav>

<a href="dashboard.jsp">Home</a>

<a href="packages.jsp">Packages</a>

<a href="hotels.jsp">Hotels</a>

<a href="my_bookings.jsp">My Bookings</a>

</nav>

<section class="packages-section">

<h2>Available Travel Packages</h2>

<div class="package-container">

<%
PackageDAO packageDAO = new PackageDAO();

List<Package> packages = packageDAO.getAllPackages();

for(Package pkg : packages){
%>

<div class="package-card">

<h3><%= pkg.getPackageName() %></h3>

<p><strong>Destination:</strong>
<%= pkg.getDestination() %></p>

<p><strong>Duration:</strong>
<%= pkg.getDurationDays() %> Days</p>

<p><strong>Price:</strong>
₹<%= pkg.getPrice() %></p>

<a class="book-btn"
href="booking.jsp?packageId=<%= pkg.getPackageId() %>">
Book Now
</a>

</div>

<%
}
%>

</div>

</section>

</body>
</html>