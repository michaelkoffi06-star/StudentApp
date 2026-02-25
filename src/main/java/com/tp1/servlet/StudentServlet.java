package com.tp1.servlet;

import com.tp1.dao.StudentDAO;
import com.tp1.model.Student;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/")
public class StudentServlet extends HttpServlet {

    private StudentDAO studentDAO;

    public void init() {
        studentDAO = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if (action == null) {
                listStudents(request, response);
            } else {
                switch (action) {
                    case "new":
                        showForm(request, response);
                        break;
                    case "insert":
                        insertStudent(request, response);
                        break;
                    case "delete":
                        deleteStudent(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "update":
                        updateStudent(request, response);
                        break;
                    default:
                        listStudents(request, response);
                        break;
                }
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void listStudents(HttpServletRequest request,
                              HttpServletResponse response)
            throws SQLException, IOException, ServletException {

        List<Student> listStudents = studentDAO.selectAllStudents();
        request.setAttribute("listStudents", listStudents);
        RequestDispatcher dispatcher = request.getRequestDispatcher("list.jsp");
        dispatcher.forward(request, response);
    }

    private void showForm(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        RequestDispatcher dispatcher = request.getRequestDispatcher("form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertStudent(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, IOException {

        String nom      = request.getParameter("nom");
        String prenom   = request.getParameter("prenom");
        String email    = request.getParameter("email");
        int age         = Integer.parseInt(request.getParameter("age"));
        String filiere  = request.getParameter("filiere");

        Student newStudent = new Student(nom, prenom, email, age, filiere);
        studentDAO.insertStudent(newStudent);
        response.sendRedirect(request.getContextPath() + "/");
    }

    private void deleteStudent(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        studentDAO.deleteStudent(id);
        response.sendRedirect(request.getContextPath() + "/");
    }

    private void showEditForm(HttpServletRequest request,
                              HttpServletResponse response)
            throws SQLException, ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        Student existingStudent = studentDAO.selectStudent(id);
        request.setAttribute("student", existingStudent);
        RequestDispatcher dispatcher = request.getRequestDispatcher("form.jsp");
        dispatcher.forward(request, response);
    }

    private void updateStudent(HttpServletRequest request,
                               HttpServletResponse response)
            throws SQLException, IOException {

        int id          = Integer.parseInt(request.getParameter("id"));
        String nom      = request.getParameter("nom");
        String prenom   = request.getParameter("prenom");
        String email    = request.getParameter("email");
        int age         = Integer.parseInt(request.getParameter("age"));
        String filiere  = request.getParameter("filiere");

        Student student = new Student(id, nom, prenom, email, age, filiere);
        studentDAO.updateStudent(student);
        response.sendRedirect(request.getContextPath() + "/");
    }
}