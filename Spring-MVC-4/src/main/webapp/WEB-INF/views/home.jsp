<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Enrollment System</title>

<style>

body{
    font-family: Arial;
    margin:0;
    background: linear-gradient(to right,#667eea,#764ba2);
    color:black;
}

/* Navbar */

.navbar{
    width:100%;
    background:#222;
    padding:15px 0;
    position:fixed;
    top:0;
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

/* Home Section */

.home{
    height:100vh;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    text-align:center;
    padding:20px;
}

.home h1{
    font-size:48px;
    margin-bottom:10px;
}

.home p{
    max-width:700px;
    font-size:20px;
    line-height:30px;
}

/* Button */

.btn{
    margin-top:30px;
    padding:14px 30px;
    background:green;
    color:white;
    text-decoration:none;
    font-size:18px;
    border-radius:6px;
    animation: blink 1s infinite;
}

.btn:hover{
    background:green;
}

/* Blink Animation */

@keyframes blink{
    0%{opacity:1;}
    50%{opacity:0.3;}
    100%{opacity:1;}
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

<!-- Home Content -->

<div class="home">

<h1>Welcome to Student Enrollment System</h1>

<p>
This system helps manage student registrations, courses, and schedules efficiently.
You can easily enroll new students, manage their course details, and keep records organized.
</p>

<a href="/student-enrollment-form" class="btn">Enroll New Student</a>

</div>

</body>
</html>
