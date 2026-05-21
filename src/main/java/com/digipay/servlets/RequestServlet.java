package com.digipay.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.digipay.connection.DBConnection;

@WebServlet("/processRequest")
public class RequestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer currentUserId = (Integer) session.getAttribute("user_id");

        if (currentUserId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String payerEmail = request.getParameter("payerEmail");
        String amountParam = request.getParameter("amount");
        String note = request.getParameter("note");

        if (payerEmail == null || amountParam == null || amountParam.trim().isEmpty()) {
            response.sendRedirect("home.jsp?status=error&msg=Invalid request inputs");
            return;
        }

        double amount = Double.parseDouble(amountParam);
        Connection conn = null;
        PreparedStatement psUser = null;
        PreparedStatement psTx = null;
        PreparedStatement psNotif = null;
        ResultSet rsUser = null;

        try {
            conn = DBConnection.getConnection();

            // To find users email
            String findUserSql = "SELECT id FROM users WHERE email = ?";
            psUser = conn.prepareStatement(findUserSql);
            psUser.setString(1, payerEmail);
            rsUser = psUser.executeQuery();

            if (rsUser.next()) {
                int payerId = rsUser.getInt("id");

                if (payerId == currentUserId) {
                    response.sendRedirect("home.jsp?status=error&msg=You cannot request money from yourself");
                    return;
                }
                //value will be store in transactions table

                String insertTxSql = "INSERT INTO transactions (sender_id, receiver_id, amount, timestamp) VALUES (?, ?, ?, NOW())";
                psTx = conn.prepareStatement(insertTxSql);
                psTx.setInt(1, payerId);
                psTx.setInt(2, currentUserId);
                psTx.setDouble(3, amount);
                psTx.executeUpdate();

                response.sendRedirect("home.jsp?status=success&amt=" + amount + "&user=" + payerEmail);

            } else {

                response.sendRedirect("home.jsp?status=error&msg=Target user email not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp?status=error&msg=System request processing exception");
        } finally {

            try { if(rsUser != null) rsUser.close(); } catch(Exception e){}
            try { if(psUser != null) psUser.close(); } catch(Exception e){}
            try { if(psTx != null) psTx.close(); } catch(Exception e){}
            try { if(psNotif != null) psNotif.close(); } catch(Exception e){}
            try { if(conn != null) conn.close(); } catch(Exception e){}
        }
    }
}
