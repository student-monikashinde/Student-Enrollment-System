<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<script type="text/javascript">

function deleteConfirm(){
	return confirm("Are you sure! want to delete it ?")
}

</script>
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

/* Page Title */

h1{
    text-align:center;
    margin-top:90px;
    color:white;
}

/* Table Container */

.table-container{
    width:90%;
    margin:auto;
    margin-top:30px;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0px 5px 20px black;

    max-height:500px;
    overflow-y:auto;
}

/* Table */

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#667eea;
    color:white;
    padding:10px;
    position:sticky;
    top:0;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#ddd;
}

/* Buttons */

#update{
  color: green;
  text-decoration: none;
  margin: 5px;
  background-color: white;
  padding: 5px 10px;
  border:1px solid green;
  border-radius:5px;
}

#delete{
  color: red;
  text-decoration: none;
  margin: 5px;
  background-color: white;
  padding: 5px 10px;
  border:1px solid red;
  border-radius:5px;
}

#update:hover{
  background:green;
  color:white;
}

#delete:hover{
  background:red;
  color:white;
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

<h1>All Enrolled Students</h1>

<div class="table-container">

<table border="1">

<tr>
<th>Id</th>
<th>Name</th>
<th>Email</th>
<th>Qualification</th>
<th>Gender</th>
<th>Mobile Number</th>
<th>Address</th>
<th>Course</th>
<th>Timming</th>
<th>Course Duration</th>
<th>Action</th>
</tr>

<c:forEach var="student" items="${students}">
<tr>
<td>${student.id}</td>
<td>${student.name}</td>
<td>${student.email}</td>
<td>${student.qualification}</td>
<td>${student.gender}</td>
<td>${student.mobno}</td>
<td>${student.address}</td>
<td>${student.course}</td>
<td>${student.timming}</td>
<td>${student.courseDuration}</td>

<td>
<a href="edit?id=${student.id}" id="update">Update</a>
<a href="delete?id=${student.id}" id="delete" onclick=" return deleteConfirm()">Delete</a>
</td>
</tr> 

</c:forEach>

<tr>
<c:if test="${students==null or students.isEmpty()}">
<td style="text-align: center" colspan="11">Student Not Found</td>
</c:if>
</tr>
</table>

</div>

</body>
</html>
