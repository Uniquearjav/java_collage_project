package com.college;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/fees")
public class FeeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (Integer) session.getAttribute("studentId");
        String sql = "SELECT total_fee, paid_amount FROM fees WHERE student_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                            "Fee record not found.");
                    return;
                }

                BigDecimal total = rs.getBigDecimal("total_fee");
                BigDecimal paid = rs.getBigDecimal("paid_amount");
                BigDecimal pending = total.subtract(paid).max(BigDecimal.ZERO);
                String status = pending.compareTo(BigDecimal.ZERO) == 0 ? "Paid" : "Pending";

                request.setAttribute("total", total);
                request.setAttribute("paid", paid);
                request.setAttribute("pending", pending);
                request.setAttribute("status", status);
                request.getRequestDispatcher("/fees.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to retrieve fee details.", e);
        }
    }
}
