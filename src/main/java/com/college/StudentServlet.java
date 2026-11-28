package com.college;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/student")
public class StudentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");
        String sql = "SELECT full_name, dob, academic_year, course, marks " +
                     "FROM students WHERE student_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                            "Student record not found.");
                    return;
                }

                request.setAttribute("name", rs.getString("full_name"));
                request.setAttribute("dob", rs.getDate("dob"));
                request.setAttribute("year", rs.getString("academic_year"));
                request.setAttribute("course", rs.getString("course"));
                request.setAttribute("marks", rs.getBigDecimal("marks"));
                request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to retrieve student details.", e);
        }
    }
}
