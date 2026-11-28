package com.college;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null ||
                username.isBlank() || password.isBlank()) {
            response.sendRedirect("login.jsp?error=1");
            return;
        }

        String sql = "SELECT student_id, password_hash FROM users WHERE username = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username.trim());

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next() && BCrypt.checkpw(password, rs.getString("password_hash"))) {
                    HttpSession oldSession = request.getSession(false);
                    if (oldSession != null) oldSession.invalidate();

                    HttpSession session = request.getSession(true);
                    request.changeSessionId();
                    session.setAttribute("studentId", rs.getInt("student_id"));
                    session.setAttribute("username", username.trim());
                    session.setMaxInactiveInterval(15 * 60);

                    response.sendRedirect("student");
                    return;
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to authenticate. Check database settings.", e);
        }

        response.sendRedirect("login.jsp?error=1");
    }
}
