package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

    	 Student s = new Student();
    	    s.setName(req.getParameter("name"));
    	    s.setCourse(req.getParameter("course"));
    	    s.setEmail(req.getParameter("email"));
    	    s.setPhone(req.getParameter("phone"));
    	    s.setGender(req.getParameter("gender"));
    	    s.setAge(Integer.parseInt(req.getParameter("age")));

    	    StudentDAO.saveStudent(s);
    	    res.sendRedirect("listStudents.jsp");
    }
}
