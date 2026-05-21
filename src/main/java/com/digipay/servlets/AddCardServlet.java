package com.digipay.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.digipay.connection.DBConnection;

@WebServlet("/LinkCardServlet")
public class AddCardServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        //  active logged-in user's session
        HttpSession session = request.getSession();
        Integer currentUserId = (Integer) session.getAttribute("user_id");

        //safe login recall
        if (currentUserId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // data for link c card
        String cardNumber = request.getParameter("cardNumber");
        String cardType = request.getParameter("cardType");
        String expiryMonth = request.getParameter("expiryMonth");
        String expiryYear = request.getParameter("expiryYear");
        String expiryDate = expiryMonth + "/" + expiryYear;
        String cvv = request.getParameter("cvv");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            // 3. Prepare database query
            String sql = "INSERT INTO cards (user_id, card_number, card_type, expiry_date, cvv) VALUES (?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);

            ps.setInt(1, currentUserId);
            ps.setString(2, cardNumber);
            ps.setString(3, cardType);
            ps.setString(4, expiryDate);
            ps.setString(5, cvv);


            int rowsAffected = ps.executeUpdate();

            if (rowsAffected > 0) {

                response.sendRedirect("home.jsp?cardLinked=success");
            } else {
                response.sendRedirect("link-card.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("link-card.jsp?error=exception");
        } finally {

            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}