<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Edit</title>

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
    position:fixed;
    top:0;
    left:0;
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
    transition:0.3s;
}

.navbar ul li a:hover{
    color:#667eea;
}

/* Form Container */

.main{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    margin-top:60px;
}

.form-container{
    width:450px;
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0px 5px 20px black;
}

h1{
    text-align:center;
    color:#444;
    margin-bottom:20px;
}

table{
    width:100%;
}

td{
    padding:8px;
}

input[type=text],
input[type=email],
select{
    width:100%;
    padding:8px;
    border:1px solid #ccc;
    border-radius:6px;
}

input[type=submit]{
    width:100%;
    padding:10px;
    background:#667eea;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
}

input[type=submit]:hover{
    background:#5a67d8;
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

<div class="main">

<div class="form-container">

<h3 style="color: green; font-weight: bold; text-align: center;">${msg}</h3>
<h1>Student Edit Form</h1>

<form:form action= "update" modelAttribute="student" method="post">

<table>

<tr>
<td>Enter Id :</td>
<td> <form:input path="id"/> </td>
</tr>

<tr>
<td>Enter Name :</td>
<td><form:input path="name"/></td>
</tr>

<tr>
<td>Enter Email :</td>
<td><form:input path="email"/></td>
</tr>

<tr>
<td>Qualification :</td>
<td>
<form:select path="qualification">
<form:option value="Bsc">Bsc</form:option>
<form:option value="Msc">Msc</form:option>
<form:option value="BCA">BCA</form:option>
<form:option value="MCA">MCA</form:option>
<form:option value="BCS">BCS</form:option>
<form:option value="MCS">MCS</form:option>
<form:option value="BE">BE</form:option>
<form:option value="BTECH">BTECH</form:option>
<form:option value="MTECH">MTECH</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Gender :</td>
<td>
<form:radiobutton path="gender" value="Male"/> Male
<form:radiobutton path="gender" value="Female"/> Female
</td>
</tr>

<tr>
<td>Choose Course :</td>
<td>
<form:select path="course">
<form:option value="Core Java">Core Java</form:option>
<form:option value="Full Stack Java">Full Stack Java</form:option>
<form:option value="Core Python">Core Python</form:option>
<form:option value="Full Stack Python">Full Stack Python</form:option>
<form:option value="Spring Boot Microservices">Spring Boot Microservices</form:option>
<form:option value="Web Development">Web Development</form:option>
<form:option value="Java With SQL">Java With SQL</form:option>
<form:option value="Python With SQL">Python With SQL</form:option>
<form:option value="React">React</form:option>
<form:option value="C++">C++</form:option>
<form:option value="C">C</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Timming :</td>
<td>
<form:checkbox path="timming" value="Morning"/> Morning
<form:checkbox path="timming" value="Afternoon"/> Afternoon
<form:checkbox path="timming" value="Evening"/> Evening
</td>
</tr>

<tr>
<td>Mobile No :</td>
<td><form:input path="mobno"/></td>
</tr>

<tr>
<td>Address :</td>
<td><form:input path="address"/></td>
</tr>

</table>

<br>
<input type="submit" value="Update Student">

</form:form>

</div>
</div>

</body>
</html>
