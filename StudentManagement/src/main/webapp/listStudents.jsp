<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>
<%@ page import="com.model.Student" %>
<%@ page import="com.dao.StudentDAO" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body class="bg-light">

<div class="container mt-5">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-primary">Student Management System</h2>
        <a href="addStudent.jsp" class="btn btn-success">+ Add Student</a>
    </div>

    <div class="card shadow">
        <div class="card-body">

            <table class="table table-bordered table-hover text-center align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Course</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Gender</th>
                        <th>Age</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    List<Student> list = StudentDAO.getAllStudents();

                    if (list != null && !list.isEmpty()) {
                        for (Student s : list) {
                %>
                    <tr>
                        <td><%= s.getId() %></td>
                        <td><%= s.getName() %></td>
                        <td><%= s.getCourse() %></td>
                        <td><%= s.getEmail() %></td>
                        <td><%= s.getPhone() %></td>
                        <td><%= s.getGender() %></td>
                        <td><%= s.getAge() %></td>
                        <td>
                            <a href="GetStudentServlet?id=<%= s.getId() %>"
                               class="btn btn-warning btn-sm">
                                Edit
                            </a>

                            <a href="DeleteStudentServlet?id=<%= s.getId() %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Are you sure you want to delete this student?');">
                                Delete
                            </a>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="8" class="text-danger fw-bold">
                            No students found
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>

            </table>

        </div>
    </div>

</div>

</body>
</html>
