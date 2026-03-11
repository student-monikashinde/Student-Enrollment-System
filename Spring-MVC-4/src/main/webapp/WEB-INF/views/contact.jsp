<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact</title>

<style>

body{
    margin:0;
    font-family:Arial;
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

/* Contact Section */

.container{
    text-align:center;
    margin-top:100px;
    color:white;
}

.container h1{
    font-size:40px;
}

.info{
    margin-top:30px;
    font-size:20px;
    line-height:35px;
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

<h1>Contact Us</h1>

<div class="info">

<p>📍 Address: Pune, Maharashtra, India</p>

<p>📞 Phone: +91 8668376902</p>

<p>📧 Email: studentenrollment@gmail.com</p>

<p>🕒 Office Hours: Monday - Friday (9:00 AM - 6:00 PM)</p>

</div>

</div>

</body>
</html>
