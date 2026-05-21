package com.digipay.servlets;

import java.io.IOException;
import java.io.PrintWriter;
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

@WebServlet("/getNotifications")
public class GetNotificationsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        Integer currentUserId = (Integer) session.getAttribute("user_id");


        if (currentUserId == null) {
            out.print("{\"unreadCount\":0,\"notifications\":[]}");
            return;
        }

        Connection conn = null;
        PreparedStatement psCount = null;
        PreparedStatement psList = null;
        ResultSet rsCount = null;
        ResultSet rsList = null;

        try {
            conn = DBConnection.getConnection();
            // Database query
            String countSql = "SELECT COUNT(*) FROM notifications WHERE user_id = ?";
            psCount = conn.prepareStatement(countSql);
            psCount.setInt(1, currentUserId);
            rsCount = psCount.executeQuery();
            int unreadCount = 0;
            if (rsCount.next()) {
                unreadCount = rsCount.getInt(1);
            }

            String listSql = "SELECT type, title, message FROM notifications WHERE user_id = ? ORDER BY id DESC LIMIT 5";
            psList = conn.prepareStatement(listSql);
            psList.setInt(1, currentUserId);
            rsList = psList.executeQuery();

            StringBuilder json = new StringBuilder();
            json.append("{");
            json.append("\"unreadCount\":").append(unreadCount).append(",");
            json.append("\"notifications\":[");

            boolean first = true;
            while (rsList.next()) {
                if (!first) {
                    json.append(",");
                }
                json.append("{");
                json.append("\"type\":\"").append(rsList.getString("type")).append("\",");
                json.append("\"title\":\"").append(rsList.getString("title")).append("\",");
                json.append("\"message\":\"").append(rsList.getString("message")).append("\"");
                json.append("}");
                first = false;
            }
            json.append("]");
            json.append("}");

            out.print(json.toString());

        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"unreadCount\":0,\"notifications\":[],\"error\":\"Exception occurred\"}");
        } finally {
            try { if (rsCount != null) rsCount.close(); } catch (Exception e) {}
            try { if (rsList != null) rsList.close(); } catch (Exception e) {}
            try { if (psCount != null) psCount.close(); } catch (Exception e) {}
            try { if (psList != null) psList.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}