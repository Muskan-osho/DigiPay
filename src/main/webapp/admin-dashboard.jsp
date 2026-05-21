<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.digipay.connection.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>DigiPay - Admin Command Center</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f6f9; margin: 0; padding: 20px; }
        .container { max-width: 1300px; margin: 0 auto; }
        .header { background: #1a2a3a; color: white; padding: 25px; border-radius: 12px; margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center;}
        .logout-btn { background: #e74c3c; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; text-decoration: none; font-weight: bold;}
        .stats-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; margin-bottom: 30px; }
        .stat-card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.05); text-align: center; border-left: 5px solid #0070ba; }
        .stat-card h3 { margin: 0; color: #7f8c8d; font-size: 14px; }
        .stat-card p { font-size: 28px; font-weight: bold; margin: 10px 0 0 0; color: #1a2a3a; }


        .utility-bar { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.05); margin-bottom: 20px; display: flex; gap: 20px; align-items: center; justify-content: space-between; }
        .search-box input, .action-form input, .action-form select { padding: 10px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; }
        .btn { padding: 10px 15px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; color: white; }
        .btn-primary { background: #0070ba; }
        .btn-danger { background: #e74c3c; }
        .btn-success { background: #2ecc71; }

        table { width: 100%; background: white; border-collapse: collapse; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background-color: #2c3e50; color: white; }
        tr:hover { background-color: #f9f9f9; }
        .badge { padding: 5px 10px; border-radius: 20px; font-size: 11px; font-weight: bold; text-transform: uppercase;}
        .badge-user { background: #3498db; color: white; }
        .badge-admin { background: #9b59b6; color: white; }
        .badge-active { background: #2ecc71; color: white; }
        .badge-frozen { background: #e74c3c; color: white; }
    </style>

    <script>

        function filterTable() {
            let input = document.getElementById("searchKey").value.toUpperCase();
            let rows = document.getElementById("userTableBody").getElementsByTagName("tr");
            for (let i = 0; i < rows.length; i++) {
                let nameCell = rows[i].getElementsByTagName("td")[1];
                let emailCell = rows[i].getElementsByTagName("td")[2];
                if (nameCell || emailCell) {
                    let text = (nameCell.textContent || nameCell.innerText) + " " + (emailCell.textContent || emailCell.innerText);
                    rows[i].style.display = text.toUpperCase().indexOf(input) > -1 ? "" : "none";
                }
            }
        }
    </script>
</head>
<body>
    <%

        String role = (String) session.getAttribute("user_role");
        if (role == null || !role.equalsIgnoreCase("ADMIN")) {
            response.sendRedirect("login.jsp?error=unauthorized_access");
            return;
        }

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();


            String action = request.getParameter("adminAction");
            if (action != null) {
                int targetId = Integer.parseInt(request.getParameter("targetUserId"));

                if (action.equals("toggleStatus")) {
                    String currentStatus = request.getParameter("currentStatus");
                    String newStatus = currentStatus.equalsIgnoreCase("ACTIVE") ? "FROZEN" : "ACTIVE";
                    PreparedStatement ps = conn.prepareStatement("UPDATE users SET account_status = ? WHERE id = ?");
                    ps.setString(1, newStatus);
                    ps.setInt(2, targetId);
                    ps.executeUpdate();
                    ps.close();
                }
                else if (action.equals("adjustWallet")) {
                    double amount = Double.parseDouble(request.getParameter("adjustmentAmount"));
                    String modType = request.getParameter("modificationType");

                    String sqlUpdate = modType.equals("CREDIT") ?
                        "UPDATE users SET balance = balance + ? WHERE id = ?" :
                        "UPDATE users SET balance = balance - ? WHERE id = ?";

                    PreparedStatement ps = conn.prepareStatement(sqlUpdate);
                    ps.setDouble(1, amount);
                    ps.setInt(2, targetId);
                    ps.executeUpdate();
                    ps.close();
                }

                response.sendRedirect("admin-dashboard.jsp");
                return;
            }


            int totalUsers = 0;
            double totalSystemBalance = 0.0;
            Statement statsStmt = conn.createStatement();
            ResultSet rsStats = statsStmt.executeQuery("SELECT COUNT(*) as total_count, SUM(balance) as total_bal FROM users WHERE role != 'ADMIN'");
            if(rsStats.next()) {
                totalUsers = rsStats.getInt("total_count");
                totalSystemBalance = rsStats.getDouble("total_bal");
            }
            rsStats.close();
            statsStmt.close();
    %>
    <div class="container">
        <div class="header">
            <div>
                <h2 style="margin:0;">DigiPay Administration Workspace</h2>
                <p style="margin:5px 0 0 0; opacity:0.8;">Admin Identity Session: <%= session.getAttribute("user_name") %></p>
            </div>
            <a href="welcome.jsp" class="logout-btn">Terminate Session</a>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <h3>Active Platform Consumer Entities</h3>
                <p><%= totalUsers %></p>
            </div>
            <div class="stat-card">
                <h3>Aggregated Circulating Liquidity Capital</h3>
                <p>$<%= String.format("%.2f", totalSystemBalance) %></p>
            </div>
        </div>

        <div class="utility-bar">
            <div class="search-box">
                <strong>Search Filters:</strong>
                <input type="text" id="searchKey" onkeyup="filterTable()" placeholder="Filter by customer name or email...">
            </div>

            <form class="action-form" method="POST" style="display:flex; gap:10px; align-items:center;">
                <input type="hidden" name="adminAction" value="adjustWallet">
                <strong>Liquidity Adjustment Tool:</strong>
                <input type="number" name="targetUserId" placeholder="User ID" style="width:70px;" required>
                <select name="modificationType">
                    <option value="CREDIT">CREDIT (+)</option>
                    <option value="DEBIT">DEBIT (-)</option>
                </select>
                <input type="number" step="0.01" name="adjustmentAmount" placeholder="Amount ($)" style="width:100px;" required>
                <button type="submit" class="btn btn-primary">Execute Adjustment</button>
            </form>
        </div>

        <h3>Platform Ledger Directory Auditing</h3>
        <table>
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Full Name</th>
                    <th>Email Handle</th>
                    <th>Phone Vector</th>
                    <th>Liquidity Assets</th>
                    <th>Clearance Tier</th>
                    <th>Security Flag Status</th>
                    <th style="text-align:center;">Operational Controls Actions</th>
                </tr>
            </thead>
            <tbody id="userTableBody">
                <%
                    Statement userListStmt = conn.createStatement();
                    ResultSet rsUsers = userListStmt.executeQuery("SELECT id, fullname, email, phone, balance, role, account_status FROM users");

                    while(rsUsers.next()) {
                        int userId = rsUsers.getInt("id");
                        String userRole = rsUsers.getString("role");
                        String accountStatus = rsUsers.getString("account_status");
                        if(accountStatus == null) accountStatus = "ACTIVE";
                %>
                <tr>
                    <td><%= userId %></td>
                    <td><b><%= rsUsers.getString("fullname") %></b></td>
                    <td><%= rsUsers.getString("email") %></td>
                    <td><%= rsUsers.getString("phone") %></td>
                    <td>$<%= String.format("%.2f", rsUsers.getDouble("balance")) %></td>
                    <td>
                        <span class="badge <%= userRole.equalsIgnoreCase("ADMIN") ? "badge-admin" : "badge-user" %>">
                            <%= userRole %>
                        </span>
                    </td>
                    <td>
                        <span class="badge <%= accountStatus.equalsIgnoreCase("ACTIVE") ? "badge-active" : "badge-frozen" %>">
                            <%= accountStatus %>
                        </span>
                    </td>
                    <td style="text-align:center;">
                        <% if (!userRole.equalsIgnoreCase("ADMIN")) { %>
                            <form method="POST" style="display:inline;">
                                <input type="hidden" name="adminAction" value="toggleStatus">
                                <input type="hidden" name="targetUserId" value="<%= userId %>">
                                <input type="hidden" name="currentStatus" value="<%= accountStatus %>">
                                <button type="submit" class="btn <%= accountStatus.equalsIgnoreCase("ACTIVE") ? "btn-danger" : "btn-success" %>" style="padding: 5px 10px; font-size:12px;">
                                    <%= accountStatus.equalsIgnoreCase("ACTIVE") ? "Freeze Wallet" : "Unfreeze Wallet" %>
                                </button>
                            </form>
                        <% } else { %>
                            <span style="color:#aaa; font-size:12px; font-style:italic;">System Protected</span>
                        <% } %>
                    </td>
                </tr>
                <%
                    } // End loop
                    rsUsers.close();
                    userListStmt.close();
                %>
            </tbody>
        </table>
    </div>
    <%
        } catch (Exception e) {
            out.println("<div style='color:red; padding:20px; background:#ffebeb; border-radius:8px; margin:20px;'>");
            out.println("<h3>Admin Dashboard Processing Exception:</h3>");
            out.println("<p>" + e.getMessage() + "</p></div>");
            e.printStackTrace();
        } finally {
            if (conn != null) conn.close();
        }
    %>
</body>
</html>