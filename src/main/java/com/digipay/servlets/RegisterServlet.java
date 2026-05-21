package com.digipay.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.sql.*;
import com.digipay.connection.DBConnection;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        String name = request.getParameter("fullname");
        String email = request.getParameter("email");
        String phone = request.getParameter("contact");
        String addr = request.getParameter("address");
        String pass = request.getParameter("password");


        name = (name == null) ? "" : name.trim();
        email = (email == null) ? "" : email.trim();
        phone = (phone == null) ? "" : phone.trim();
        addr = (addr == null) ? "" : addr.trim();
        pass = (pass == null) ? "" : pass;

        String errorMsg = null;

        if (name.isEmpty()) {
            errorMsg = "Full name is required.";
        } else if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            errorMsg = "Please enter a valid email address.";
        } else if (phone.length() < 10) {
            errorMsg = "Phone number must be at least 10 digits.";
        } else if (addr.isEmpty()) {
            errorMsg = "Address is required.";
        } else if (pass.length() < 8) {
            errorMsg = "Password must be at least 8 digits.";
        }

        if (errorMsg != null) {
            response.sendRedirect("signup.jsp?error=" + URLEncoder.encode(errorMsg, "UTF-8"));
            return;
        }


        Connection conn = null;
        try {
            conn = DBConnection.getConnection();


            if (conn == null) {
                System.out.println("ERROR: DBConnection.getConnection() returned null!");
                response.sendRedirect("signup.jsp?error=Database+Connection+Failed");
                return;
            }


            String checkSql = "SELECT id FROM users WHERE email = ? OR phone = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setString(1, email);
            checkPs.setString(2, phone);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                response.sendRedirect("signup.jsp?error=" + URLEncoder.encode("Email or Phone already registered.", "UTF-8"));
                return;
            }

            String sql = "INSERT INTO users (fullname, email, phone, address, password, balance) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, addr);
            pstmt.setString(5, pass);
            pstmt.setDouble(6, 100.00); // Initial balance

            int rows = pstmt.executeUpdate();

            if (rows > 0) {

                response.sendRedirect("home.jsp");
            } else {
                response.sendRedirect("signup.jsp?error=Registration+Failed");
            }

        } catch (Exception e) {
            e.printStackTrace(); // This is for you to see in IntelliJ Console
            response.sendRedirect("signup.jsp?error=" + URLEncoder.encode("Error: " + e.getMessage(), "UTF-8"));
        } finally {
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }
    }
}