<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">
        <h3 class="mb-4 text-center">Add Student</h3>

        <form action="AddStudentServlet" method="post">

<input type="text" name="name" class="form-control mb-2" placeholder="Name" required>
<input type="text" name="course" class="form-control mb-2" placeholder="Course" required>
<input type="email" name="email" class="form-control mb-2" placeholder="Email" required>
<input type="text" name="phone" class="form-control mb-2" placeholder="Phone" required>

<select name="gender" class="form-control mb-2" required>
    <option value="">Select Gender</option>
    <option>Male</option>
    <option>Female</option>
</select>

<input type="number" name="age" class="form-control mb-3" placeholder="Age" required>

<button class="btn btn-primary w-100">Add Student</button>
</form>


        <a href="listStudents.jsp" class="btn btn-link mt-3">Back to List</a>
    </div>
</div>

</body>
</html>
