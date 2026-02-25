package com.tp1.dao;

import com.tp1.model.Student;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/tp1_db";
    private String jdbcUsername = "root";
    private String jdbcPassword = "jean1234";

    private static final String INSERT_STUDENT_SQL =
            "INSERT INTO student (nom, prenom, email, age, filiere) VALUES (?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_STUDENTS =
            "SELECT * FROM student";

    private static final String SELECT_STUDENT_BY_ID =
            "SELECT * FROM student WHERE id = ?";

    private static final String DELETE_STUDENT_SQL =
            "DELETE FROM student WHERE id = ?";

    private static final String UPDATE_STUDENT_SQL =
            "UPDATE student SET nom = ?, prenom = ?, email = ?, age = ?, filiere = ? WHERE id = ?";


    protected Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver MySQL introuvable", e);
        }
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // CREATE
    public void insertStudent(Student student) throws SQLException {
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(INSERT_STUDENT_SQL)) {

            ps.setString(1, student.getNom());
            ps.setString(2, student.getPrenom());
            ps.setString(3, student.getEmail());
            ps.setInt(4, student.getAge());
            ps.setString(5, student.getFiliere());
            ps.executeUpdate();
        }
    }

    // READ (ALL)
    public List<Student> selectAllStudents() {
        List<Student> students = new ArrayList<>();

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_ALL_STUDENTS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                students.add(new Student(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("email"),
                        rs.getInt("age"),
                        rs.getString("filiere")
                ));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return students;
    }

    // READ (BY ID)
    public Student selectStudent(int id) {
        Student student = null;

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_STUDENT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                student = new Student(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("email"),
                        rs.getInt("age"),
                        rs.getString("filiere")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return student;
    }

    // DELETE
    public void deleteStudent(int id) throws SQLException {
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(DELETE_STUDENT_SQL)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    // UPDATE
    public void updateStudent(Student student) throws SQLException {
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(UPDATE_STUDENT_SQL)) {

            ps.setString(1, student.getNom());
            ps.setString(2, student.getPrenom());
            ps.setString(3, student.getEmail());
            ps.setInt(4, student.getAge());
            ps.setString(5, student.getFiliere());
            ps.setInt(6, student.getId());
            ps.executeUpdate();
        }
    }
}