<%@ page import="com.model.Student" %>
<%
    Student student = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4">
        <h3 class="mb-4 text-center">Edit Student</h3>

        <form action="UpdateStudentServlet" method="post">

           <input type="hidden" name="id" value="<%= student.getId() %>">

<input type="text" name="name" value="<%= student.getName() %>" class="form-control mb-2">
<input type="text" name="course" value="<%= student.getCourse() %>" class="form-control mb-2">
<input type="email" name="email" value="<%= student.getEmail() %>" class="form-control mb-2">
<input type="text" name="phone" value="<%= student.getPhone() %>" class="form-control mb-2">

<select name="gender" class="form-control mb-2">
    <option <%= student.getGender().equals("Male")?"selected":"" %>>Male</option>
    <option <%= student.getGender().equals("Female")?"selected":"" %>>Female</option>
</select>

<input type="number" name="age" value="<%= student.getAge() %>" class="form-control mb-3">

<button class="btn btn-primary w-100">Update Student</button>

        </form>

        <a href="listStudents.jsp" class="btn btn-link mt-3">Back to List</a>
    </div>
</div>

</body>
</html>
