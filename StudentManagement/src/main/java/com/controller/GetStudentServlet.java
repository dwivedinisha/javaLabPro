package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.StudentDAO;
import com.model.Student;

@WebServlet("/GetStudentServlet")
public class GetStudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Student student = StudentDAO.getStudentById(id);

        request.setAttribute("student", student);
        request.getRequestDispatcher("editStudent.jsp")
               .forward(request, response);
    }
}
