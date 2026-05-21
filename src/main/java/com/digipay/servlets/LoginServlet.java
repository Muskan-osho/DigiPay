package com.digipay.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import com.digipay.connection.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        System.out.println("DEBUG: Email received is [" + email + "] and Password is [" + pass + "]");

        if (email == null) email = "";
        if (pass == null) pass = "";

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();


            if (conn == null) {
                System.out.println("Login Error: Database connection is null!");
                response.sendRedirect("login.jsp?error=database_connection_error");
                return;
            }


            String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email.trim());
            pstmt.setString(2, pass); // Don't trim password in case user has spaces

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                HttpSession session = request.getSession();


                String userRole = rs.getString("role");

                session.setAttribute("user_id", rs.getInt("id"));
                session.setAttribute("user_name", rs.getString("fullname"));
                session.setAttribute("user_email", rs.getString("email"));
                session.setAttribute("user_balance", rs.getDouble("balance"));
                session.setAttribute("user_role", userRole); // Dynamic role tracking

                if ("ADMIN".equalsIgnoreCase(userRole)) {
                    System.out.println("DEBUG: Admin logged in successfully. Redirecting to Admin Control Center.");
                    response.sendRedirect("admin-dashboard.jsp");
                } else {
                    System.out.println("DEBUG: Regular user logged in successfully. Redirecting to Home Page.");
                    response.sendRedirect("home.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();


            response.setContentType("text/html");
            response.getWriter().println("<h1>DigiPay Database Authentication Error Trace:</h1>");
            response.getWriter().println("<p style='color:red; font-size:18px;'>Error Message: " + e.getMessage() + "</p>");
            response.getWriter().println("<pre>");
            e.printStackTrace(response.getWriter());
            response.getWriter().println("</pre>");

        } finally {
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
}