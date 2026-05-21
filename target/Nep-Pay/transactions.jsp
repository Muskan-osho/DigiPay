<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession, java.sql.*, com.digipay.connection.DBConnection" %>
<%

    if (session.getAttribute("user_name") == null || session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

        if (session.getAttribute("user_name") == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        Integer currentUserId = (Integer) session.getAttribute("user_id");


        Double balance = 0.0;
        Connection connBalanceCheck = null;
        PreparedStatement psBalanceCheck = null;
        ResultSet rsBalanceCheck = null;

        try {
            connBalanceCheck = DBConnection.getConnection();
            String balQuery = "SELECT balance FROM users WHERE id = ?";
            psBalanceCheck = connBalanceCheck.prepareStatement(balQuery);
            psBalanceCheck.setInt(1, currentUserId);
            rsBalanceCheck = psBalanceCheck.executeQuery();

            if (rsBalanceCheck.next()) {
                balance = rsBalanceCheck.getDouble("balance");

                session.setAttribute("user_balance", balance);
            }
        } catch (Exception e) {
            e.printStackTrace();

            Double cachedBal = (Double) session.getAttribute("user_balance");
            if (cachedBal != null) { balance = cachedBal; }
        } finally {
            try { if(rsBalanceCheck != null) rsBalanceCheck.close(); } catch(Exception e){}
            try { if(psBalanceCheck != null) psBalanceCheck.close(); } catch(Exception e){}
            try { if(connBalanceCheck != null) connBalanceCheck.close(); } catch(Exception e){}
        }

        Double rewards = 2500.0;

    String msg = "";
    String msgType = "";


    if ("POST".equalsIgnoreCase(request.getMethod()) && "execute_payment".equals(request.getParameter("form_action"))) {
        String serviceName = request.getParameter("service_name");
        String priceStr = request.getParameter("service_price");
        String consumerDetails = request.getParameter("consumer_details");
        double servicePrice = Double.parseDouble(priceStr);

        if (balance < servicePrice) {
            msg = "Insufficient funds! Please load money into your wallet account first.";
            msgType = "error";
        } else {
            Connection conn = null;
            PreparedStatement psUpdateBalance = null;
            PreparedStatement psInsertTx = null;

            try {
                conn = DBConnection.getConnection();
                conn.setAutoCommit(false); // Start transaction block


                String updateQuery = "UPDATE users SET balance = balance - ? WHERE id = ?";
                psUpdateBalance = conn.prepareStatement(updateQuery);
                psUpdateBalance.setDouble(1, servicePrice);
                psUpdateBalance.setInt(2, currentUserId);
                psUpdateBalance.executeUpdate();


                String insertQuery = "INSERT INTO transactions (amount, sender_id, receiver_id, timestamp) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
                psInsertTx = conn.prepareStatement(insertQuery);
                psInsertTx.setDouble(1, servicePrice);
                psInsertTx.setInt(2, currentUserId);
                psInsertTx.setInt(3, currentUserId);
                psInsertTx.executeUpdate();

                conn.commit();


                balance = balance - servicePrice;
                session.setAttribute("user_balance", balance);

                msg = "Successfully paid Rs. " + String.format("%.2f", servicePrice) + " for " + serviceName + "!";
                msgType = "success";

            } catch (Exception e) {
                if (conn != null) { try { conn.rollback(); } catch (SQLException ex) {} }
                e.printStackTrace();
                msg = "An internal database error occurred during settlement handling.";
                msgType = "error";
            } finally {
                try { if(psUpdateBalance != null) psUpdateBalance.close(); } catch(Exception e){}
                try { if(psInsertTx != null) psInsertTx.close(); } catch(Exception e){}
                try { if(conn != null) conn.close(); } catch(Exception e){}
            }
        }
    }

    String urlAction = request.getParameter("action");
    String urlService = request.getParameter("service");
    String urlPrice = request.getParameter("price");
    String urlIcon = request.getParameter("icon");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DigiPay - Dynamic Transaction Center</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-main: #f4f7fc;
            --card-bg: #ffffff;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --brand-blue: #4a90e2;
            --brand-light-blue: #e3f2fd;
            --green-success: #28a745;
            --red-danger: #dc3545;
            --border-color: #f1f5f9;
        }

        body {
            margin: 0;
            padding: 20px;
            background-color: var(--bg-main);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            color: var(--text-dark);
            box-sizing: border-box;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: var(--brand-blue);
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .dashboard-top-layout {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 24px;
            margin-bottom: 24px;
            align-items: start;
        }

        .panel-card {
            background-color: var(--card-bg);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.02);
            box-sizing: border-box;
        }

        .sidebar-wrapper {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .balance-strip {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border-color);
        }

        .balance-item-box {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .balance-item-box i { font-size: 1.4rem; color: var(--brand-blue); }
        .balance-title-stack span { font-size: 0.7rem; color: var(--text-muted); font-weight: 700; letter-spacing: 0.5px; }
        .balance-title-stack h2 { margin: 2px 0 0 0; font-size: 1.15rem; font-weight: 700; }
        .visibility-btn { background: none; border: none; color: var(--text-muted); cursor: pointer; font-size: 1rem; padding: 4px; }
        .sidebar-section-title { font-size: 1rem; font-weight: 700; margin: 0 0 16px 0; }
        .utility-action-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px 8px; text-align: center; }

        .utility-node {
            display: flex;
            flex-direction: column;
            align-items: center;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
        }

        .utility-node i { font-size: 1.3rem; color: var(--brand-blue); margin-bottom: 8px; transition: transform 0.2s; }
        .utility-node:hover i { transform: translateY(-2px); }
        .utility-node span { font-size: 0.72rem; font-weight: 600; line-height: 1.2; color: var(--text-dark); }
        .more-arrow-btn { width: 28px; height: 28px; border-radius: 50%; background-color: var(--brand-light-blue); display: flex; align-items: center; justify-content: center; margin-top: 4px; }
        .more-arrow-btn i { font-size: 0.8rem !important; margin-bottom: 0 !important; }

        .ledger-header-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .ledger-header-row h1 { font-size: 1.3rem; font-weight: 700; margin: 0; }
        .ledger-search-box { position: relative; }
        .ledger-search-box input { padding: 8px 16px 8px 36px; border: 1px solid var(--border-color); border-radius: 20px; font-size: 0.85rem; width: 220px; background-color: var(--bg-main); outline: none; }
        .ledger-search-box i { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: var(--text-muted); font-size: 0.85rem; }

        .history-table { width: 100%; border-collapse: collapse; text-align: left; }
        .history-table th { padding: 12px; font-size: 0.85rem; font-weight: 700; color: var(--text-muted); border-bottom: 2px solid var(--border-color); }
        .history-table td { padding: 16px 12px; border-bottom: 1px solid var(--border-color); vertical-align: middle; }

        .timestamp-stack, .description-stack { display: flex; flex-direction: column; }
        .timestamp-stack .date-lbl { font-weight: 600; color: var(--text-dark); }
        .timestamp-stack .time-lbl, .description-stack .secondary-desc { font-size: 0.75rem; color: var(--text-muted); margin-top: 2px; }
        .description-stack .primary-desc { font-weight: 700; color: var(--text-dark); }

        .status-pill { display: inline-block; padding: 4px 12px; border-radius: 12px; font-size: 0.7rem; font-weight: 700; background-color: var(--brand-light-blue); color: var(--brand-blue); text-transform: uppercase; }
        .amount-val { font-weight: 700; white-space: nowrap; }
        .amount-val.negative { color: #000000; }
        .amount-val.positive { color: var(--green-success); }

        .embedded-checkout-panel { background: #fff; border: 2px solid var(--brand-blue); border-radius: 12px; padding: 20px; margin-bottom: 25px; }
        .checkout-flex { display: flex; flex-wrap: wrap; gap: 15px; align-items: flex-end; }
        .chk-input-group { display: flex; flex-direction: column; flex: 1; min-width: 200px; }
        .chk-input-group label { font-size: 0.75rem; font-weight: 700; text-transform: uppercase; margin-bottom: 6px; color: var(--text-muted); }
        .chk-input-group input { padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; font-size: 0.9rem; }
        .btn-confirm-pay { background: var(--brand-blue); color: #fff; border: none; padding: 11px 20px; font-weight: 600; border-radius: 6px; cursor: pointer; text-transform: uppercase; }
        .btn-confirm-pay:hover { background: #357abd; }

        .alert-banner { padding: 12px; border-radius: 8px; margin-bottom: 20px; font-size: 0.9rem; font-weight: 600; }
        .alert-banner.error { background: #fef2f2; color: #dc2626; border: 1px solid #fee2e2; }
        .alert-banner.success { background: #f0fdf4; color: #16a34a; border: 1px solid #bbf7d0; }

        .dashboard-bottom-layout { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; margin-top: 24px; }
        .bottom-panel { min-height: 180px; }
        .bottom-panel .utility-action-grid { margin-top: 10px; }
        @media (max-width: 1024px) { .dashboard-top-layout, .dashboard-bottom-layout { grid-template-columns: 1fr; } }

                .promo-card {
                    padding: 0 !important; /* Clears standard card padding for immersive edge-to-edge media */
                    overflow: hidden;
                    display: flex;
                    flex-direction: column;
                    border: 1px solid var(--border-color);
                    transition: transform 0.3s ease, box-shadow 0.3s ease;
                }

                .promo-card:hover {
                    transform: translateY(-4px);
                    box-shadow: 0 8px 20px rgba(74, 144, 226, 0.1);
                }

                .promo-media-container {
                    position: relative;
                    width: 100%;
                    height: 140px;
                    background-color: #0f172a;
                    overflow: hidden;
                }

                .promo-media {
                    width: 100%;
                    height: 100%;
                    object-fit: cover;
                    opacity: 0.85;
                }

                .promo-overlay {
                    position: absolute;
                    top: 12px;
                    left: 12px;
                    z-index: 2;
                }

                .promo-badge {
                    background: var(--red-danger);
                    color: #ffffff;
                    font-size: 0.65rem;
                    font-weight: 800;
                    text-transform: uppercase;
                    padding: 4px 10px;
                    border-radius: 20px;
                    letter-spacing: 0.5px;
                    box-shadow: 0 2px 6px rgba(0,0,0,0.15);
                }

                .promo-content {
                    padding: 16px;
                    display: flex;
                    flex-direction: column;
                    gap: 6px;
                }

                .promo-content h4 {
                    margin: 0;
                    font-size: 0.95rem;
                    font-weight: 700;
                    color: var(--text-dark);
                }

                .promo-content p {
                    margin: 0;
                    font-size: 0.78rem;
                    color: var(--text-muted);
                    line-height: 1.4;
                }

                .promo-btn {
                    margin-top: 6px;
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                    color: var(--brand-blue);
                    text-decoration: none;
                    font-size: 0.8rem;
                    font-weight: 700;
                    transition: gap 0.2s;
                }

                .promo-btn:hover {
                    gap: 10px;
                }
                .alert-banner {
                            padding: 12px;
                            border-radius: 8px;
                            margin-bottom: 20px;
                            font-size: 0.9rem;
                            font-weight: 600;
                            /* Add these two lines for a smooth animation effect */
                            transition: opacity 0.5s ease, transform 0.5s ease;
                            opacity: 1;
                }
    </style>
</head>
<body>

    <a href="${pageContext.request.contextPath}/home.jsp" class="back-link">
        <i class="fas fa-arrow-left"></i> Back to Home
    </a>

    <% if(!msg.isEmpty()) { %>
        <div class="alert-banner <%= msgType %>">❖ <%= msg %></div>
    <% } %>

    <% if("book".equals(urlAction) && urlService != null) { %>
        <div class="embedded-checkout-panel">
            <h3 style="margin: 0 0 15px 0; color: var(--brand-blue); display: flex; align-items: center; gap: 8px;">
                <i class="fas <%= urlIcon %>"></i> Authorize <%= urlService %> Utility Checkout
            </h3>
            <form action="transactions.jsp" method="POST">
                <input type="hidden" name="form_action" value="execute_payment">
                <input type="hidden" name="service_name" value="<%= urlService %>">
                <input type="hidden" name="service_price" value="<%= urlPrice %>">

                <div class="checkout-flex">
                    <div class="chk-input-group">
                        <label>Consumer Number / Account Details Reference</label>
                        <input type="text" name="consumer_details" placeholder="e.g. Bank Account Number/ Phone Number" required>
                    </div>
                    <div class="chk-input-group" style="max-width: 150px; flex: none;">
                        <label>Amount Due</label>
                        <input type="text" value="Rs. <%= urlPrice %>" disabled style="background: #f1f5f9; font-weight: 700;">
                    </div>
                    <button type="submit" class="btn-confirm-pay">Confirm Payment</button>
                    <a href="transactions.jsp" class="back-link" style="margin-bottom: 12px; margin-left: 10px;">Cancel</a>
                </div>
            </form>
        </div>
    <% } %>

    <div class="dashboard-top-layout">
        <div class="sidebar-wrapper">
            <div class="panel-card">
                <div class="balance-strip">
                    <div class="balance-item-box">
                        <i class="fas fa-wallet"></i>
                        <div class="balance-title-stack">
                            <span>NPR Balance</span>
                            <h2 id="balance-txt">Rs. <%= String.format("%.2f", balance) %></h2>
                        </div>
                    </div>
                    <button class="visibility-btn" onclick="toggleBalanceMask()">
                        <i id="eye-icon" class="fas fa-eye"></i>
                    </button>
                </div>

                <div class="balance-strip" style="border: none; padding-bottom: 0; margin-top: 15px;">
                    <div class="balance-item-box">
                        <i class="fas fa-award"></i>
                        <div class="balance-title-stack">
                            <span>Reward Points</span>
                            <h2 id="rewards-txt"><%= rewards %> Points</h2>
                        </div>
                    </div>
                    <a href="#" class="back-link" style="margin-bottom: 0;"></a>
                </div>
            </div>

            <div class="panel-card">
                <h3 class="sidebar-section-title">Core Services</h3>
                <div class="utility-action-grid">
                    <div class="utility-node">
                        <i class="fas fa-wallet"></i>
                        <span><a href="request.jsp" style="text-decoration: none; color: inherit; display: block;">Load Money</a></span>
                    </div>
                    <div class="utility-node">
                        <i class="fas fa-paper-plane"></i>
                        <span><a href="send.jsp" style="text-decoration: none; color: inherit; display: block;">Send Money</a></span>
                    </div>
                </div>
            </div>
            <div class="panel-card promo-card" style="border-color: #10b981;"> <div class="promo-media-container">
                                <img src="https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=400&q=80" alt="Fly with DigiPay" class="promo-media">

                                <div class="promo-overlay">
                                    <span class="promo-badge" style="background: #10b981;">10% Cashback</span>
                                </div>
                            </div>
                            <div class="promo-content">
                                <h4>Explore More for Less!</h4>
                                <p>Book your domestic flight tickets or luxury bus packages today and get instant cashback directly into your wallet profile.</p>
                                <a href="transactions.jsp?action=book&service=Airlines%20Ticket&icon=fa-plane&price=4500.00" class="promo-btn" style="color: #10b981;">Book Tickets <i class="fas fa-arrow-right"></i></a>
                            </div>
                        </div>

                        <div class="panel-card promo-card">
                            <div class="promo-media-container">
                                <img src="https://images.unsplash.com/photo-1621416894569-0f39ed31d247?auto=format&fit=crop&w=400&q=80" alt="Special Offer" class="promo-media">
                                <div class="promo-overlay">
                                    <span class="promo-badge">Limited Offer</span>
                                </div>
                            </div>
                            <div class="promo-content">
                                <h4>Zero Fee Utilities!</h4>
                                <p>Pay your Electricity & Khanepani bills this week with absolutely no added service charges.</p>
                                <a href="#utilities" class="promo-btn">Pay Now <i class="fas fa-arrow-right"></i></a>
                            </div>
                        </div>
        </div>

        <div class="panel-card" style="height: 100%;">
            <div class="ledger-header-row">
                <h1>Transaction History</h1>
                <div class="ledger-search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Search by name or type...">
                </div>
            </div>

            <table class="history-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Status</th>
                        <th style="text-align: right;">Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    Connection histCon = null;
                    PreparedStatement psList = null;
                    ResultSet rsList = null;

                    try {
                        if (currentUserId != null) {
                            histCon = DBConnection.getConnection();

                            String query = "SELECT t.amount, t.timestamp, t.sender_id, " +
                                           "u_recv.email AS receiver_email, u_send.email AS sender_email " +
                                           "FROM transactions t " +
                                           "JOIN users u_recv ON t.receiver_id = u_recv.id " +
                                           "JOIN users u_send ON t.sender_id = u_send.id " +
                                           "WHERE t.sender_id = ? OR t.receiver_id = ? " +
                                           "ORDER BY t.timestamp DESC";

                            psList = histCon.prepareStatement(query);
                            psList.setInt(1, currentUserId);
                            psList.setInt(2, currentUserId);
                            rsList = psList.executeQuery();

                            boolean hasData = false;
                            while (rsList.next()) {
                                hasData = true;
                                double txAmount = rsList.getDouble("amount");
                                int senderId = rsList.getInt("sender_id");
                                Timestamp txTimestamp = rsList.getTimestamp("timestamp");

                                String fullDate = (txTimestamp != null) ? txTimestamp.toString() : "";
                                String dateDisplay = !fullDate.isEmpty() ? fullDate.substring(0, 10) : "N/A";
                                String timeDisplay = !fullDate.isEmpty() ? fullDate.substring(11, 16) : "N/A";

                                boolean isExpense = (senderId == currentUserId);
                                String primaryDesc = isExpense ? "Money Transfer Sent" : "Money Received";
                                String secondaryDesc = isExpense ? "To: " + rsList.getString("receiver_email") : "From: " + rsList.getString("sender_email");
                                String amountClass = isExpense ? "negative" : "positive";
                                String amountSign = isExpense ? "-Rs. " : "+Rs. ";
                    %>
                                <tr>
                                    <td>
                                        <div class="timestamp-stack">
                                            <span class="date-lbl"><%= dateDisplay %></span>
                                            <span class="time-lbl"><%= timeDisplay %></span>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="description-stack">
                                            <span class="primary-desc"><%= primaryDesc %></span>
                                            <span class="secondary-desc"><%= secondaryDesc %></span>
                                        </div>
                                    </td>
                                    <td><span class="status-pill">Completed</span></td>
                                    <td style="text-align: right;">
                                        <span class="amount-val <%= amountClass %>">
                                            <%= amountSign %><%= String.format("%.2f", txAmount) %>
                                        </span>
                                    </td>
                                </tr>
                    <%
                            }
                            if (!hasData) {
                    %>
                                <tr>
                                    <td colspan="4" style="text-align: center; color: var(--text-muted); padding: 30px;">
                                        No history logs found in your ledger statement pipeline.
                                    </td>
                                </tr>
                    <%
                            }
                        }
                    } catch(Exception e) {
                        e.printStackTrace();
                    %>
                        <tr>
                            <td colspan="4" style="text-align: center; color: var(--red-danger); padding: 30px;">
                                Error processing system transaction ledger.
                            </td>
                        </tr>
                    <%
                    } finally {
                        try { if(rsList != null) rsList.close(); } catch(Exception e){}
                        try { if(psList != null) psList.close(); } catch(Exception e){}
                        try { if(histCon != null) histCon.close(); } catch(Exception e){}
                    }
                    %>
                </tbody>
            </table>
        </div>
    </div>
    <div class="dashboard-bottom-layout">

            <div class="panel-card bottom-panel">
                <h3 class="sidebar-section-title">Utility & Bill Payments</h3>
                <div class="utility-action-grid">
                    <a href="transactions.jsp?action=book&service=Topup%20%26%20Data&icon=fa-mobile-screen-button&price=100.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-mobile-screen-button"></i><span>Topup & Data</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Electricity&icon=fa-lightbulb&price=1250.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-lightbulb"></i><span>Electricity</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Khanepani&icon=fa-faucet-drip&price=450.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-faucet-drip"></i><span>Khanepani</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Internet&icon=fa-wifi&price=1500.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-wifi"></i><span>Internet</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Govt.%20Payment&icon=fa-building-columns&price=500.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-building-columns"></i><span>Govt. Payment</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Traffic%20Fine&icon=fa-traffic-light&price=1000.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-traffic-light"></i><span>Traffic Fine</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Education%20Fee&icon=fa-graduation-cap&price=5000.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-graduation-cap"></i><span>Education Fee</span>
                    </a>
                    </div>
            </div>

            <div class="panel-card bottom-panel">
                <h3 class="sidebar-section-title">Travels & Ticketing</h3>
                <div class="utility-action-grid">
                    <a href="transactions.jsp?action=book&service=Airlines%20Ticket&icon=fa-plane&price=4500.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-plane"></i><span>Airlines</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Intl%20Airlines&icon=fa-earth-americas&price=25000.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-earth-americas"></i><span>Intl Airlines</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Hotel%20Booking&icon=fa-hotel&price=3500.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-hotel"></i><span>Hotels</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Bus%20Ticket&icon=fa-bus&price=1200.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-bus"></i><span>Bus Ticket</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Movie%20Ticket&icon=fa-film&price=350.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-film"></i><span>Movies</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Cable%20Car&icon=fa-cable-car&price=700.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-cable-car"></i><span>Cable Car</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Event%20Ticket&icon=fa-calendar-check&price=1500.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-calendar-check"></i><span>Events</span>
                    </a>
                    </div>
            </div>

            <div class="panel-card bottom-panel">
                <h3 class="sidebar-section-title">Insurance</h3>
                <div class="utility-action-grid">
                    <a href="transactions.jsp?action=book&service=Super%20Term%20Life&icon=fa-shield-halved&price=10000.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-shield-halved"></i><span>Super Term Life</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=Sahara%20Health&icon=fa-heart-pulse&price=6000.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-heart-pulse"></i><span>Sahara Health</span>
                    </a>
                    <a href="transactions.jsp?action=book&service=eSewa%20Care&icon=fa-hand-holding-hand&price=350.00" class="utility-node" style="text-decoration: none; color: inherit;">
                        <i class="fas fa-hand-holding-hand"></i><span>eSewa Care</span>
                    </a>

                </div>
            </div>

        </div>

    <script>

            let hiddenState = false;
            const realBal = "Rs. <%= String.format("%.2f", balance) %>";
            const realReward = "<%= rewards %> Points";
            const maskStr = "XXXX.XX";

            function toggleBalanceMask() {
                const balNode = document.getElementById("balance-txt");
                const rewardNode = document.getElementById("rewards-txt");
                const iconNode = document.getElementById("eye-icon");

                if (hiddenState) {
                    balNode.innerText = realBal;
                    rewardNode.innerText = realReward;
                    iconNode.className = "fas fa-eye";
                    hiddenState = false;
                } else {
                    balNode.innerText = maskStr;
                    rewardNode.innerText = maskStr;
                    iconNode.className = "fas fa-eye-slash";
                    hiddenState = true;
                }
            }


            document.addEventListener("DOMContentLoaded", function() {
                const alertBanner = document.querySelector(".alert-banner");
                if (alertBanner) {
                    setTimeout(function() {

                        alertBanner.style.opacity = "0";
                        alertBanner.style.transform = "translateY(-10px)";


                        setTimeout(function() {
                            alertBanner.style.display = "none";
                        }, 500);
                    }, 5000);
                }
            });
        </script>
    <script>
           document.addEventListener("DOMContentLoaded", function() {
                const alertBanner = document.querySelector(".alert-banner");
                    if (alertBanner) {
                      setTimeout(function() {
                          alertBanner.style.opacity = "0";
                          alertBanner.style.transform = "translateY(-10px)";
                          setTimeout(function() {
                          alertBanner.style.display = "none";
                      }, 500);
                    }, 1000);
                }
           });
    </script>
</body>
</html>