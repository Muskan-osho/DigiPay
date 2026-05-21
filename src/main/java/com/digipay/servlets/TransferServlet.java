package com.digipay.servlets;

import com.digipay.connection.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/processTransfer")
public class TransferServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        Integer senderId = (Integer) session.getAttribute("user_id");

        if (senderId == null) {
            response.sendRedirect("login.jsp?error=Session Expired");
            return;
        }

        String receiverEmail = request.getParameter("receiverEmail");
        String amountParam = request.getParameter("amount");

        if (receiverEmail == null || amountParam == null || amountParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home.jsp?error=Invalid inputs");
            return;
        }

        double amount = Double.parseDouble(amountParam);

        Connection con = null;
        PreparedStatement psBal = null;
        PreparedStatement psSub = null;
        PreparedStatement psGetRec = null;
        PreparedStatement psAdd = null;
        PreparedStatement psHist = null;
        ResultSet rs = null;
        ResultSet rsRec = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            psBal = con.prepareStatement("SELECT balance FROM wallets WHERE user_id=?");
            psBal.setInt(1, senderId);
            rs = psBal.executeQuery();

            if (rs.next() && rs.getDouble("balance") >= amount) {

                psSub = con.prepareStatement("UPDATE wallets SET balance = balance - ? WHERE user_id=?");
                psSub.setDouble(1, amount);
                psSub.setInt(2, senderId);
                psSub.executeUpdate();

                psGetRec = con.prepareStatement("SELECT id FROM users WHERE email=?");
                psGetRec.setString(1, receiverEmail);
                rsRec = psGetRec.executeQuery();

                int receiverId = -1;
                if (rsRec.next()) {
                    receiverId = rsRec.getInt("id");
                }

                if (receiverId != -1) {

                    psAdd = con.prepareStatement("UPDATE wallets SET balance = balance + ? WHERE user_id = ?");
                    psAdd.setDouble(1, amount);
                    psAdd.setInt(2, receiverId);
                    psAdd.executeUpdate();

                    psHist = con.prepareStatement("INSERT INTO transactions (sender_id, receiver_id, amount) VALUES (?, ?, ?)");
                    psHist.setInt(1, senderId);
                    psHist.setInt(2, receiverId);
                    psHist.setDouble(3, amount);
                    psHist.executeUpdate();

                    con.commit();

                    response.sendRedirect("home.jsp?status=success&amt=" + amount + "&user=" + receiverEmail);
                    return;
                } else {
                    con.rollback();

                    response.sendRedirect("home.jsp?status=error&msg=Receiver not found");
                    return;
                }
            } else {
                if (con != null) con.rollback();

                response.sendRedirect("home.jsp?status=error&msg=Insufficient Funds");
                return;
            }
        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            e.printStackTrace();

            response.sendRedirect("home.jsp?status=error&msg=System processing exception");
            return;
        }
         finally {
            try { if (rsRec != null) rsRec.close(); } catch (Exception e) {}
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (psBal != null) psBal.close(); } catch (Exception e) {}
            try { if (psSub != null) psSub.close(); } catch (Exception e) {}
            try { if (psGetRec != null) psGetRec.close(); } catch (Exception e) {}
            try { if (psAdd != null) psAdd.close(); } catch (Exception e) {}
            try { if (psHist != null) psHist.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}