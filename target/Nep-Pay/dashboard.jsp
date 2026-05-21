<%@ page import="java.sql.*, com.paypal.connection.DBConnection" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if(userId == null) { response.sendRedirect("index.jsp"); return; }
%>
<html>
<head>
    <title>Digipay Dashboard</title>
    <style>
        body { background: #f5f7fa; font-family: Arial; padding: 20px; text-align: center; }
        .balance-card { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); display: inline-block; min-width: 300px; }
        .amt { font-size: 48px; color: #003087; font-weight: bold; }
        .nav { margin-bottom: 30px; text-align: right; }
        .transfer-btn { background: #0070ba; color: white; padding: 10px 20px; border-radius: 20px; text-decoration: none; }
    </style>
</head>
<body>
    <div class="nav">
        <span>Hi, <%= session.getAttribute("username") %> | </span>
        <a href="LogoutServlet">Logout</a>
    </div>

    <div class="balance-card">
        <p>PayPal Balance</p>
        <%
            try(Connection con = DBConnection.getConnection()){
                PreparedStatement ps = con.prepareStatement("SELECT balance FROM wallets WHERE user_id = ?");
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                if(rs.next()){
        %>
            <div class="amt">$<%= rs.getDouble("balance") %></div>
        <% } } catch(Exception e){} %>

        <br><br>
        <hr>
        <h3>Send Money</h3>
        <form action="TransferServlet" method="post">
            <input type="email" name="receiverEmail" placeholder="Recipient Email" style="width:80%; padding:10px; margin:5px;"><br>
            <input type="number" name="amount" placeholder="Amount" step="0.01" style="width:80%; padding:10px; margin:5px;"><br>
            <button type="submit" class="transfer-btn" style="border:none; cursor:pointer; margin-top:10px;">Send Now</button>
        </form>
    </div>
</body>
</html>