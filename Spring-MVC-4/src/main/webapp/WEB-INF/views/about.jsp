<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About</title>

<style>

body{
    font-family: Arial;
    margin:0;
    background: linear-gradient(to right,#667eea,#764ba2);
}

/* Navbar */

.navbar{
    width:100%;
    background:#222;
    padding:15px 0;
}

.navbar ul{
    list-style:none;
    margin:0;
    padding:0;
    display:flex;
    justify-content:center;
}

.navbar ul li{
    margin:0 20px;
}

.navbar ul li a{
    text-decoration:none;
    color:white;
    font-size:18px;
    font-weight:bold;
}

.navbar ul li a:hover{
    color:#667eea;
}

/* Content */

.container{
    text-align:center;
    margin-top:100px;
    padding:20px;
    color:white;
}

.container h1{
    font-size:40px;
}

.container p{
    font-size:20px;
    max-width:800px;
    margin:auto;
    line-height:30px;
}

</style>

</head>
<body>

<!-- Navbar -->

<div class="navbar">
<ul>
<li><a href="/">Home</a></li>
<li><a href="/student-enrollment-form">Enroll Student</a></li>
<li><a href="/students-list">Students List</a></li>
<li><a href="/about">About</a></li>
<li><a href="/contact">Contact</a></li>
</ul>
</div>

<div class="container">

<h1>About Student Enrollment System</h1>

<p>
The Student Enrollment System is a web-based application developed to manage
student registration and course enrollment efficiently. This system allows
users to add new students, view enrolled students, update student information,
and manage course details in an organized manner.
</p>

<p>
This application is built using Spring Boot, JSP, and MySQL to provide
a simple and user-friendly interface for managing student data.
</p>

</div>

</body>
</html>
