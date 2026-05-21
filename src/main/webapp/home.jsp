<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession, java.sql.*, com.digipay.connection.DBConnection" %>
<%

    if (session.getAttribute("user_name") == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        String name = (String) session.getAttribute("user_name");
        Integer currentUserId = (Integer) session.getAttribute("user_id");
        Double balance = 0.0;

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DBConnection.getConnection();
        ps = con.prepareStatement("SELECT balance FROM wallets WHERE user_id = ?");
        ps.setInt(1, currentUserId);
        rs = ps.executeQuery();

        if (rs.next()) {
            balance = rs.getDouble("balance");
            session.setAttribute("user_balance", balance);
        }
    } catch (Exception e) {
        e.printStackTrace();
        if (session.getAttribute("user_balance") != null) {
            balance = (Double) session.getAttribute("user_balance");
        }
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>

<%
    String status = request.getParameter("status");
    String amt = request.getParameter("amt");
    String targetUser = request.getParameter("user");
    String errMsg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <title>DigiPay - Home</title>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; background-color: #f5f7fa; margin: 0; color: #2c2e2f; }
        .navbar { background-color: #ffffff; border-bottom: 1px solid #e5e5e5; padding: 12px 10%; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 1000; }
        .nav-left { display: flex; align-items: center; }
        .logo-container img { height: 35px; margin-right: 30px; cursor: pointer; }
        .nav-links a { color: #112b77; text-decoration: none; margin: 0 15px; font-weight: 700; font-size: 15px; }
        .nav-links a:hover { color: #0070ba; }
        .logout-btn { color: #0070ba !important; border: 1px solid #0070ba; padding: 6px 18px; border-radius: 20px; }
        .promo-banner { background-color: #002244; color: white; padding: 25px 10%; display: flex; align-items: center; }
        .promo-banner h1 { margin: 0; font-size: 22px; font-weight: 400; }
        .main-wrapper { padding: 20px 10%; display: grid; grid-template-columns: 2fr 1fr; gap: 20px; }
        .action-container { display: grid; grid-template-columns: 1fr 1fr; gap: 25px; }
        .card { background: white; padding: 40px 20px; border-radius: 10px; border: 1px solid #e5e5e5; text-align: center; }
        .card h2 { font-size: 20px; color: #112b77; margin: 10px 0; }
        .card p { font-size: 15px; color: #6c7378; padding: 0 10px; min-height: 45px; }
        .btn-blue { background-color: #0070ba; color: white; border: none; padding: 12px 40px; border-radius: 25px; font-weight: bold; cursor: pointer; margin-top: 15px; font-size: 15px; }
        .btn-blue:hover { background-color: #005ea6; }
        .balance-card { background: white; padding: 25px; border-radius: 10px; border: 1px solid #e5e5e5; }
        .balance-title { font-size: 14px; font-weight: bold; color: #112b77; text-transform: uppercase; letter-spacing: 1px; }
        .amount { font-size: 32px; font-weight: 300; margin: 15px 0; color: #2c2e2f; }
        .currency { font-size: 16px; color: #6c7378; }
        .wallet-card {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%) !important;
            color: white !important;
            border: none !important;
            transition: transform 0.3s ease;
            text-align: center !important;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .wallet-card:hover {
            transform: translateY(-5px);
        }
        .wallet-card h2 {
            color: white !important;
            font-size: 22px !important;
            margin: 15px 0 !important;
        }
        .wallet-card p {
            color: rgba(255, 255, 255, 0.9) !important;
            font-size: 15px !important;
            margin-bottom: 25px !important;
            min-height: auto !important;
        }
        .btn-wallet {
            background-color: white !important;
            color: #112b77 !important;
            border: none !important;
            padding: 12px 25px !important;
            border-radius: 25px !important;
            font-weight: bold !important;
            cursor: pointer;
            font-size: 15px;
            width: fit-content; /* Makes the button only as wide as the text */
            align-self: flex-start;
        }
        .btn-wallet:hover {
            background-color: #f0f0f0 !important;
        }
        .card-icon-header {
            position: relative;
            width: 100%;
        }
        .secure-badge {
            position: absolute;
            top: 5px;
            left: 45px;
            background: #ffc107;
            color: #000;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
        }
        .urgent-banner {
            background-color: #d93025;
            color: white;
            padding: 12px 10%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .main-footer { background: #fff; padding: 40px 10%; border-top: 1px solid #e5e5e5; margin-top: 50px; }
        .footer-top { display: flex; align-items: center; margin-bottom: 20px; }
        .footer-logo { height: 25px; margin-right: 40px; filter: grayscale(100%); opacity: 0.7; }
        .footer-links a { color: #112b77; font-weight: bold; text-decoration: none; margin-right: 25px; font-size: 15px; }
        .footer-divider { border: 0; border-top: 1px solid #eee; margin: 20px 0; }
        .footer-bottom { display: flex; justify-content: space-between; font-size: 13px; color: #6c7378; }
        .legal-links a { color: #112b77; text-decoration: none; font-weight: bold; margin-left: 15px; }
        .modal-blur-bg {
            display: none;
            position: fixed;
            z-index: 2000;
            left: 0; top: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(5px);
        }
        .feedback-container {
            position: absolute;
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            background: #002244; /* Dark theme for the dialogue box */
            padding: 30px;
            border-radius: 15px;
            width: 400px;
            color: white;
            box-shadow: 0 0 20px rgba(0,229,255,0.2);
        }
        .close-btn { float: right; font-size: 24px; cursor: pointer; color: #00e5ff; }
        .contact-methods { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 20px; }
        .method { border: 1px solid #00e5ff; padding: 15px; border-radius: 10px; text-align: center; cursor: pointer; transition: 0.3s; }
        .method:hover { background: #00e5ff; color: #002244; }
        .recent-activity-container {
            padding: 20px 10%;
            margin-top: 40px;
        }

        .main-footer {
            background-color: #fff;
            padding: 40px 0;
            margin-top: 100px;
            width: 100%;
        }
        .footer-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .footer-top {
            display: flex;
            align-items: center;
            gap: 40px;
            margin-bottom: 20px;
        }
        .footer-logo-grey {
            height: 22px;
            filter: grayscale(100%);
            opacity: 0.6;
        }
        .footer-nav a {
            color: #112b77;
            font-weight: 700;
            text-decoration: none;
            margin-right: 20px;
        }
        .footer-line {
            border: 0;
            border-top: 1px solid #eee;
            margin: 20px 0;
        }
        .footer-bottom {
            display: flex;
            justify-content: space-between;
            font-size: 13px;
            color: #6c7378;
        }
        .footer-legal a {
            color: #112b77;
            text-decoration: none;
            font-weight: 700;
            margin-left: 15px;
        }
        .modal-blur-bg {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0; top: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(8px);
        }
        .modal-content {
            position: absolute;
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            background: #002244;
            color: white;
            padding: 40px;
            border-radius: 20px;
            width: 400px;
            text-align: center;
        }
        .full-width-footer {
            width: 100%;
            background-color: #fff;
            padding: 40px 0;
            margin-top: 60px;
            border-top: 1px solid #e5e5e5;
            clear: both;
        }
        .footer-content {
            max-width: 1100px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .footer-row-top {
            display: flex;
            align-items: center;
            gap: 35px;
            margin-bottom: 15px;
        }
        .footer-logo-small {
            height: 20px;
            filter: grayscale(100%);
            opacity: 0.6;
        }
        .footer-nav a {
            color: #112b77;
            font-weight: 700;
            text-decoration: none;
            font-size: 14px;
            margin-right: 20px;
        }
        .footer-divider {
            border: 0;
            border-top: 1px solid #eee;
            margin: 15px 0;
        }
        .legal-links a {
            color: #112b77;
            text-decoration: none;
            font-weight: 700;
            margin-left: 15px;
        }
        .promo-banner { display: flex; align-items: center; padding: 20px 10%; background-color: #002244; color: white; }
        .profile-trigger {
            position: relative;
            width: 60px;
            height: 60px;
            margin-right: 20px;
            cursor: pointer;
            border-radius: 50%;
            overflow: hidden;
            border: 2px solid #0070ba;
        }
        .profile-trigger img { width: 100%; height: 100%; object-fit: cover; }
        .edit-overlay {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0,0,0,0.5);
            display: flex; justify-content: center; align-items: center;
            opacity: 0; transition: 0.3s;
        }
        .profile-trigger:hover .edit-overlay { opacity: 1; }
        .chat-window {
            position: fixed; bottom: 20px; right: 20px;
            width: 350px; height: 450px;
            background: #ffffff; border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.3);
            display: flex; flex-direction: column; z-index: 2000;
        }
        .chat-header {
            background: #001c3d; color: white; padding: 15px;
            border-radius: 15px 15px 0 0; display: flex; justify-content: space-between;
        }
        .chat-body {
            flex: 1; padding: 15px; overflow-y: auto; display: flex; flex-direction: column; gap: 10px;
        }
        .message { padding: 10px; border-radius: 10px; max-width: 80%; font-size: 14px; }
        .ai-msg { background: #f0f2f5; align-self: flex-start; color: #333; }
        .user-msg { background: #0070ba; align-self: flex-end; color: white; }
        .chat-footer { padding: 10px; border-top: 1px solid #eee; display: flex; }
        .chat-footer input { flex: 1; border: none; padding: 10px; outline: none; }
        .chat-close-btn { background: none; border: none; color: white; font-size: 20px; cursor: pointer; }
        .close-btn { position: absolute; right: 20px; top: 15px; font-size: 28px; cursor: pointer; color: #00e5ff; }
         .btn-white-pill {
             background-color: white !important;
             color: #112b77 !important;
             border: none;
             padding: 10px 20px;
             border-radius: 20px;
             font-weight: bold;
             cursor: pointer;
         }
         .contact-methods {
             display: grid;
             grid-template-columns: 1fr 1fr;
             gap: 15px;
             margin-top: 25px;
         }
         .method {
             border: 1px solid #00e5ff;
             padding: 20px;
             border-radius: 12px;
             cursor: pointer;
             transition: 0.3s;
         }
         .method:hover {
             background: #00e5ff;
             color: #002244;
         }
         .method i { font-size: 24px; margin-bottom: 10px; }
         .help-dropdown {
             width: 100%;
             padding: 10px;
             margin-bottom: 10px;
             border-radius: 8px;
             border: 1px solid #ccc;
             background: white;
             font-size: 14px;
         }
         .search-container {
             display: flex;
             flex-direction: column;
             align-items: center;
         }
         .btn-search {
             background: #0070ba;
             color: white;
             border: none;
             padding: 10px 30px;
             border-radius: 20px;
             margin-top: 15px;
             cursor: pointer;
             font-weight: bold;
             width: 100%;
         }
         .btn-search:hover {
             background: #005ea6;
         }
         .modal-overlay {
             display: none; /* This ensures it stays hidden until you click Help */
             position: fixed;
             z-index: 1000;
             left: 0;
             top: 0;
             width: 100%;
             height: 100%;
             background-color: rgba(0,0,0,0.6); /* Dimmed background */
         }
         .help-dropdown {
             width: 90%;
             padding: 12px;
             margin: 10px 0;
             border-radius: 8px;
             border: 1px solid #0070ba;
             background: white;
             font-size: 16px;
             cursor: pointer;
         }
         .user-avatar-large {
             width: 150px;
             height: 150px;
             background: #0070ba;
             border-radius: 50%;
             margin: 0 auto;
             display: flex;
             justify-content: center;
             align-items: center;
             border: 4px solid #00e5ff;
             animation: pulse 2s infinite;
         }
         .btn-end-call {
             background-color: #d93025;
             color: white;
             border: none;
             width: 70px;
             height: 70px;
             border-radius: 50%;
             font-size: 24px;
             cursor: pointer;
             transition: 0.3s;
         }
         .btn-end-call:hover {
             background-color: #a51d14;
             transform: scale(1.1);
         }
         @keyframes pulse {
             0% { box-shadow: 0 0 0 0 rgba(0, 229, 255, 0.7); }
             70% { box-shadow: 0 0 0 20px rgba(0, 229, 255, 0); }
             100% { box-shadow: 0 0 0 0 rgba(0, 229, 255, 0); }
         }
         .btn-outline-dark {
             border: 2px solid #112b77;
             color: #112b77;
             padding: 10px 25px;
             border-radius: 25px;
             text-decoration: none;
             font-weight: bold;
             display: inline-block;
         }
         .btn-outline-dark:hover {
             background: #112b77;
             color: white;
         }

         .modal-blur-bg {
             display: none; /* Hidden by default */
             position: fixed;
             top: 0; left: 0;
             width: 100%; height: 100%;
             background: rgba(0, 0, 0, 0.6);
             backdrop-filter: blur(8px);
             z-index: 3000;
             justify-content: center;
             align-items: center;
         }
         .close-modal {
             position: absolute;
             top: 15px; right: 20px;
             font-size: 28px;
             color: #03e9f4;
             cursor: pointer;
         }
         .feedback-container {
             position: relative !important;
             top: 0 !important; left: 0 !important;
             transform: none !important;
             width: 400px;
             padding: 40px;
         }
         #feedbackText {
             width: 100%;
             height: 120px;
             background: transparent;
             border: 1px solid #03e9f4;
             border-radius: 5px;
             color: #03e9f4;
             padding: 10px;
             font-family: inherit;
             resize: none;
             margin-bottom: 20px;
         }
         #feedbackText:focus {
             border-color: #03e9f4;
             outline: none;
         }
         .nav-links {
             display: flex;
             align-items: center;
         }
         .settings-link {
             transition: transform 0.3s ease, color 0.3s ease;
         }
         .settings-link:hover {
            color: #005ea6;
            transform: rotate(45deg);
         }
         .dashboard-grid {
             display: flex;
             flex-direction: column;
             gap: 25px;
             max-width: 1000px;
             margin: 0 auto;
         }
         .action-row {
             display: flex;
             gap: 20px;
         }

         .info-card {
             flex: 1;
             background: #fff;
             padding: 30px;
             border-radius: 12px;
             border: 1px solid #eee;
             text-align: center;
         }
        .card-header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .card-header-flex h3 {
            margin: 0;
            font-size: 18px;
            color: #2c2e2f;
        }

        .view-all-link {
            color: #0070ba;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
        }
        .dashboard-wrapper {
            display: flex;
            flex-direction: column;
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
        }
        .main-top-section {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        .cards-column { flex: 1.2; }
        .protection-video-card {
            flex: 0.8;
            background: #fff;
            border-radius: 20px;
            padding: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            text-align: center;
        }
        .video-container {
            width: 100%;
            height: 250px;
            border-radius: 15px;
            overflow: hidden;
            margin-top: 15px;
        }
        #bg-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .recent-activity-horizontal {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: #ffffff;
            padding: 15px 35px;
            border-radius: 100px; /* Pill shape */
            margin-bottom: 40px;
            border: 1px solid #eee;
        }
        .activity-items {
            display: flex;
            align-items: center;
            gap: 40px;
        }
        .v-divider { width: 1px; height: 30px; background: #eee; }
        .m-amt.pos { color: #28a745; font-weight: bold; }
        .m-amt.neg { color: #2c2e2f; font-weight: bold; }
        .footer-row-top{
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .footer-row-bottom {
            display: flex;
            justify-content: none;
            align-items: center;
        }
        .card, .protection-side-container {
            flex: 1;
            background: #fff;
            border-radius: 20px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        .video-frame {
            width: 100%;
            height: 200px;
            border-radius: 15px;
            overflow: hidden;
            margin-top: 15px;
        }
        #bg-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .request-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background-color: transparent;
            border: 2px solid #0070ba;
            color: #0070ba;
            padding: 12px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .request-btn:hover {
            background-color: #0070ba;
            color: white;
        }

        .dashboard-row {
            display: flex;
            gap: 20px;
            align-items: stretch;
            width: 100%;
            max-width: 1100px;
            margin: 0 auto 30px auto;
        }
        .card, .protection-video-
            background: #ffffff;
            border: 1px solid #eef0f2;
            border-radius: 20px;
            padding: 20px;
            display: flex;
            flex-direction: nowrap;
            justify-content: space-between;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .video-container {
            width: 100%;
            flex-grow: 1;
            border-radius: 12px;
            overflow: hidden;
            margin: 15px 0;
            min-height: 200px;
        }
        #bg-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .video-subtext {
            font-size: 13px;
            color: #6c7378;
            margin: 0;
        }
        .equal-height-row {
            display: flex;
            gap: 20px;
            align-items: stretch; /* Forces equal height */
            width: 100%;
            max-width: 1100px;
            margin: 30px auto;
        }
        .equal-height-row .card,
        .equal-height-row .protection-video-card {
            flex: 1; /* Forces equal width (50% each)
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            border: 1px solid #eef0f2;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .video-container {
            width: 100%;
            flex-grow: 1;
            border-radius: 12px;
            overflow: hidden;
            margin: 15px 0;
        }
        #bg-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .btn-outline {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            border: 2px solid #0a0b0c;
            color: #0a0b0c;
            padding: 12px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-outline,
        .btn-outline a {
          text-decoration: none !important; /* Removes the underline */
        }
        .btn-outline:hover,
        .btn-outline a:hover {
          text-decoration: none !important;
        }
        .btn-outline:hover {
            background: #0070ba;
            color: #fff;
        }
        .video-slogan {
            font-size: 13px;
            color: #9da3a6;
            margin: 0;
        }
        .card-container {
          display: flex;
          gap: 20px;
          align-items: stretch;
          justify-content: center;
          padding: 20px;
          width: 100%;
        }
        .feature-card {
          height: 100px;
          width: 100px;
          flex: 1;
          min-width: 250px;
          max-width: 300px;
          background: #fff;
          border-radius: 20px;
          padding: 30px 20px;
          text-align: center;
          box-shadow: 0 4px 15px rgba(0,0,0,0.05);
          display: flex;
          flex-direction: column;
          justify-content: space-between;
        }
        .special-blue {
          background: linear-gradient(180deg, #4f46e5, #3b82f6);
          color: white;
        }
        .btn-outline {
          width: auto;
          min-width: 120px;
          padding: 8px 16px;
          background-color: transparent;
          color: #070808;
          border: 2px solid #070808;
          border-radius: 300px;
          font-weight: 600;
          font-size: 0.75rem;
          display: inline-flex;
          align-items: center;
          justify-content: center;
          text-align: center;
          cursor: pointer;
          transition: all 0.2s ease-in-out;
          box-sizing: border-box;
          text-decoration: none;
        }
        .btn-outline:hover {
          background-color: #0070ba;
          color: #ffffff;
        }
        .btn-outline,
        .btn-outline a {
          text-decoration: none !important; /* Removes the underline */
        }
        .btn-outline:hover,
        .btn-outline a:hover {
          text-decoration: none !important;
        }
        .wallet-card .btn-outline:hover,
        .wallet-card button:hover {
          background-color: #f3f4f6 !important; /* Subtle off-white on hover */
          color: #002060 !important;
        }
        .wallet-card .btn-outline,
        .wallet-card button,
        .wallet-card a {
          background-color: #ffffff !important;
          color: #003087 !important;
          border: none !important;
          padding: 12px 24px;
          border-radius: 30px;
          font-weight: 700;
          text-decoration: none !important;
          display: inline-block;
          width: 100%;
          box-sizing: border-box;
          text-align: center;
        }
        .full-history-btn {
          display: inline-flex;
          align-items: center;
          justify-content: center;
          font-size: 0.8rem;
          color: #0070ba;
          border: 1.5px solid #0070ba;
          border-radius: 20px;
          background: transparent;
          text-decoration: none !important;
          white-space: nowrap;
          cursor: pointer;
          transition: all 0.2s ease;
        }
        .full-history-btn:hover {
          background-color: #0070ba;
          color: #ffffff;
        }
        .activity-left {
          display: flex;
          align-items: center;
          gap: 12px;
        }
        .activity-accent-bar {
          width: 4px;
          height: 28px;
          background: linear-gradient(135deg, #0070ba, #00e5ff);
          border-radius: 10px;
          display: inline-block;
        }
        .recent-activity-title {
          font-family: 'Inter', 'Segoe UI', Roboto, sans-serif;
          color: #0A2540 !important;
          font-weight: 850 !important;
          font-size: 1rem;
          text-transform: uppercase;
          letter-spacing: 1px;
          margin: 0 0 2px 0 !important;
          line-height: 1.2;
        }
        .recent-activity-subtitle {
          font-family: 'Inter', 'Segoe UI', Roboto, sans-serif;
          color: #62738d !important;
          font-weight: 500 !important;
          font-size: 0.8rem;
          text-transform: none !important;
          margin: 0 !important;
          opacity: 0.85;
        }
        .activity-text-group {
          display: flex;
          flex-direction: column;
          text-align: left;
        }
        .activity-data {
          display: flex;
          gap: 40px;
        }
        .data-item {
          display: flex;
          align-items: center;
          gap: 8px;
          font-size: 0.9rem;
        }

        .data-label {
          font-weight: 700;
          color: #070808;
        }
        .data-value.negative {
          color: #dc3545;
          font-weight: 600;
        }

        .data-value.positive {
          color: #28a745;
          font-weight: 600;
        }
         .activity-video-box {
           width: 80px;
           height: 55px;
           border-radius: 12px;
           display: flex;
           align-items: center;
           justify-content: center;
           box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
           flex-shrink: 0;
         }
         .wallet-video{
           width: 30% !important;
           height: 30% !important;
           object-fit: cover;
           pointer-events: none;
          }
         #bg-video {
           width: 30% !important;
           height: 30% !important;
           object-fit: cover;
           pointer-events: none;
         }
         .recent-activity-container {
           display: flex;
           align-items: center;
           justify-content: space-between;
           width: 100%;
           max-width: 1200px;
           background-color: #ffffff;
           border: 1px solid #e2e8f0;
           border-radius: 40px;
           padding: 15px 30px;
           box-sizing: border-box;
           margin: 20px auto;
         }

         .activity-left {
           display: flex;
           align-items: center;
           gap: 20px;
         }
         #bg-video2 {
            width: 100% !important;
            height: 100% !important;
            object-fit: cover;
            pointer-events: none;
         }
         .activity-info h2 { font-size: 20px; color: #112b77; margin: 10px 0; }
         .c-img { width: 120px; height: 120px; margin-bottom: 20px; object-fit: contain; }
         .logo {
             height: 40px;
             width: auto;
             display: flex;
             align-items: center;
             text-decoration: none;
         }
         #wallet-video{
            width: 20% !important;
            height: 40% !important;
            object-fit: cover;
            pointer-events: none;
         }

         .agreement-overlay-backdrop {
             background: rgba(4, 9, 20, 0.92);
             width: 100%;
             height: 100%;
             display: flex;
             align-items: center;
             justify-content: center;
             padding: 20px;
             position: fixed;
             top: 0;
             left: 0;
             z-index: 100000;
         }

         .agreement-scroll-box {
             background: #ffffff;
             color: #2c2e2f;
             width: 100%;
             max-width: 520px;
             border-radius: 16px;
             padding: 30px;
             text-align: left;
             box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
             border: 1px solid #e2e8f0;
         }

         .terms-inner-text {
             background: #f8fafc;
             border: 1px solid #e2e8f0;
             border-radius: 8px;
             padding: 15px;
             height: 160px;
             overflow-y: scroll;
             font-size: 13px;
             line-height: 1.5;
             color: #475569;
             margin: 15px 0;
         }

         .checkbox-container {
             display: flex;
             align-items: flex-start;
             gap: 10px;
             margin-bottom: 20px;
             cursor: pointer;
             font-size: 13.5px;
             color: #1e293b;
             user-select: none;
         }

         .checkbox-container input {
             margin-top: 3px;
             width: 16px;
             height: 16px;
             cursor: pointer;
         }
         .agreement-overlay-backdrop {
             position: fixed;
             top: 0;
             left: 0;
             width: 100%;
             height: 100%;
             background: rgba(4, 9, 20, 0.92);
             display: flex;
             align-items: center;
             justify-content: center;
             z-index: 999999;
         }

    </style>
<%

    String alertStatus = request.getParameter("status");
    String alertAmt = request.getParameter("amt");
    String alertUser = request.getParameter("user");
    String alertMsg = request.getParameter("msg");

    if (alertStatus != null) {
%>
    <div id="statusAlertModal" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.6); display: flex; align-items: center; justify-content: center; z-index: 100000; backdrop-filter: blur(4px);">
        <div style="background: #001c3d; color: #ffffff; width: 90%; max-width: 450px; border-radius: 16px; padding: 30px; position: relative; text-align: center; box-shadow: 0 15px 40px rgba(0,0,0,0.5); border: 1px solid rgba(255,255,255,0.1);">

            <button type="button" onclick="this.parentElement.parentElement.remove()" style="position: absolute; top: 15px; right: 15px; background: rgba(255,255,255,0.1); border: none; width: 28px; height: 28px; border-radius: 50%; color: #ffffff; cursor: pointer; font-size: 0.85rem; display: flex; align-items: center; justify-content: center;">✕</button>

            <% if ("success".equals(alertStatus)) { %>
                <div style="background: #2ecc71; width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px;">
                    <i class="fas fa-check" style="font-size: 1.8rem; color: white;"></i>
                </div>
                <h2 style="margin: 0 0 10px 0; color: #ffffff; font-size: 1.5rem;">Transfer Successful!</h2>
                <p style="color: #a0aec0; margin: 0 0 20px 0; font-size: 0.95rem; line-height: 1.5;">
                    You have successfully transferred <strong style="color: #00e5ff;">$<%= alertAmt != null ? String.format("%.2f", Double.parseDouble(alertAmt)) : "0.00" %> USD</strong> to <br>
                    <span style="color: #ffffff; word-break: break-all;"><%= alertUser %></span>.
                </p>
            <% } else { %>
                <div style="background: #e74c3c; width: 60px; height: 60px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px;">
                    <i class="fas fa-exclamation-triangle" style="font-size: 1.6rem; color: white;"></i>
                </div>
                <h2 style="margin: 0 0 10px 0; color: #ffffff; font-size: 1.5rem;">Transfer Failed</h2>
                <p style="color: #ef4444; margin: 0 0 20px 0; font-size: 0.95rem;"><%= alertMsg %></p>
            <% } %>

            <button type="button" onclick="this.parentElement.parentElement.remove()" style="background: #0070ba; color: white; border: none; padding: 10px 24px; border-radius: 8px; font-weight: 600; cursor: pointer; width: 100%; transition: background 0.2s;">Okay</button>
        </div>
    </div>
<% } %>

    <nav class="navbar">
        <div class="nav-left">
            <div class="logo-container">
                <img src="resources/Images/Logo.png" alt="DigiPay Logo">
            </div>
        </div>
        <div class="nav-links">
            <div class="notification-dropdown-wrapper" style="position: relative; display: inline-block;">
                <button id="notiBellBtn" style="background: none; border: none; cursor: pointer; position: relative;">
                    <i class="fas fa-bell fa-lg" style="color: black;"></i>
                    <span id="notiBadge" class="badge" style="position: absolute; top: -5px; right: -5px; background: red; color: white; border-radius: 50%; padding: 2px 6px; font-size: 10px; display: none;">0</span>
                </button>

                <div id="notiDropdownTray" style="display: none; position: absolute; right: 0; top: 35px; width: 360px; background: #071a30; border: 1px solid #1a314d; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.5); z-index: 1000;">

                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 12px 16px; border-bottom: 1px solid #1a314d;">
                        <h3 style="color: white; margin: 0; font-size: 18px;">Notifications</h3>
                        <button id="markAllReadBtn" style="background: none; border: none; color: #00a8ff; cursor: pointer; font-weight: bold; font-size: 12px;">Mark all as read</button>
                    </div>

                    <div id="notiListContainer" style="max-height: 300px; overflow-y: auto; padding: 10px;">
                        </div>
                </div>
            </div>
            <a href="settings.jsp" class="settings-link" title="Settings" style="margin-right: 15px; text-decoration: none; color: #0070ba; font-size: 1.2rem;">
                <i class="fas fa-cog"></i>
            </a>
            <a href="logout.jsp" class="logout-btn">Log Out</a>
        </div>
    </nav>

    <div style="background-color: #d93025; color: white; padding: 15px 10%; display: flex; align-items: center; justify-content: space-between;">
        <div style="display: flex; align-items: center;">
            <i class="fas fa-exclamation-triangle" style="margin-right: 15px;"></i>
            <div>
                <strong style="display: block;">Submit info to access your funds</strong>
                <span style="font-size: 14px; opacity: 0.9;">To continue having access to your funds, you'll need to add bank info via credit card.</span>
            </div>
        </div>
    </div>

    <div class="promo-banner">
        <div class="profile-trigger" onclick="location.href='profile.jsp'">
            <%
                String profilePic = (String) session.getAttribute("user_profile_pic");
                if (profilePic == null) {
                    profilePic = "resources/Images/default-avatar.png";
                }
            %>
            <img src="<%= profilePic %>" id="dashboardProfilePic" alt="Profile">
            <div class="edit-overlay"><i class="fas fa-camera"></i></div>
        </div>
        <h1>Welcome, <span id="userNameDisplay"><%= name %></span></h1>
    </div>

    <div class="main-wrapper">
        <div class="dashboard-row">
            <div class="card">
                 <img src="resources/Images/send money.jpeg" class="c-img" alt="Pay Someone">
                 <h2>Pay someone</h2>
                 <p>Pay for things you bought or a service you received.</p>
                 <a href="send.jsp" class="btn-outline"><i class="fas fa-paper-plane"></i> Send Money</a>
            </div>
        </div>

        <div class="dashboard-row">
             <div class="card">
                  <img src="resources/Images/requestmoney.jpeg" class="c-img" alt="Get Paid">
                  <h2>Get paid</h2>
                  <p>Get paid for selling something or for work you did.</p>
                  <a href="request.jsp" class="btn-outline"><i class="fas fa-hand-holding-usd"></i> Request Money</a>
             </div>
        </div>

        <div class="card wallet-card blue-gradient">
             <div class="card-icon-header">
                  <i class="fas fa-credit-card fa-3x"></i>
                  <div class="secure-badge">SECURE</div>
             </div>
             <h2>Add a card to shop</h2>
             <p>Keep your financial info secure at millions of stores.</p>
             <a href="link-card.jsp" class="btn-outline"><i class="fas fa-wallet"></i> Add to your Wallet</a>
        </div>

         <div class="protection-video-card">
              <h3>Your Money needs protection, no worries we are here!!!.</h3>
              <div class="video-container">
                    <video autoplay muted loop playsinline id="bg-video2">
                        <source src="resources/Images/BB.mp4" type="video/mp4">
                    </video>
              </div>
              <p class="video-slogan">Advanced encryption for every payment.</p>
         </div>
    </div>

    <div class="recent-activity-horizontal">
        <video autoplay muted loop playsinline id="wallet-video">
            <source src="resources/Images/stock.mp4" type="video/mp4">
        </video>
        <div class="activity-info">
            <h2>RECENT ACTIVITY</h2>
            <p>Keep track of every penny.</p>
        </div>

        <div class="activity-items">
            <%
            Connection histCon = null;
            PreparedStatement psList = null;
            ResultSet rsList = null;

            try {
                if (currentUserId != null) {
                    histCon = DBConnection.getConnection();
                    String query = "SELECT t.amount, t.sender_id, u_recv.email AS receiver_name, u_send.email AS sender_name " +
                                   "FROM transactions t " +
                                   "JOIN users u_recv ON t.receiver_id = u_recv.id " +
                                   "JOIN users u_send ON t.sender_id = u_send.id " +
                                   "WHERE t.sender_id = ? OR t.receiver_id = ? " +
                                   "ORDER BY t.timestamp DESC LIMIT 2";
                    psList = histCon.prepareStatement(query);
                    psList.setInt(1, currentUserId);
                    psList.setInt(2, currentUserId);
                    rsList = psList.executeQuery();

                    int counter = 0;
                    while (rsList.next()) {
                        double txAmount = rsList.getDouble("amount");
                        int senderId = rsList.getInt("sender_id");

                        boolean isExpense = (senderId == currentUserId);
                        String labelName = isExpense ? "Sent Money" : "Received";
                        String amtClass = isExpense ? "neg" : "pos";
                        String amtSign = isExpense ? "-$" : "+$";

                        if (counter > 0) {
            %>
                            <div class="v-divider"></div>
            <%
                        }
            %>
                        <div class="mini-item">
                            <span class="m-label"><%= labelName %></span>
                            <span class="m-amt <%= amtClass %>"><%= amtSign %><%= String.format("%.2f", txAmount) %></span>
                        </div>
            <%
                        counter++;
                    }

                    if (counter == 0) {
            %>
                        <div class="mini-item" style="width: 100%; text-align: center;">
                            <span class="m-label" style="opacity: 0.6;">No recent actions recorded</span>
                        </div>
            <%
                    }
                }
            } catch(Exception e) {
                e.printStackTrace();
            %>
                <div class="mini-item" style="width: 100%; text-align: center;">
                    <span class="m-label" style="color: red;">Error processing feed logs</span>
                </div>
            <%
            } finally {
                try { if(rsList != null) rsList.close(); } catch(Exception e){}
                try { if(psList != null) psList.close(); } catch(Exception e){}
                try { if(histCon != null) histCon.close(); } catch(Exception e){}
            }
            %>
        </div>
        <a href="transactions.jsp" class="btn-outline"><i class="fas fa-book-open"></i> My wallet &rarr;</a>
    </div>

    <footer class="full-width-footer">
        <div class="footer-content">
            <div class="footer-row-top">
                <button onclick="openHelp()">Help Center</button>
                <button onclick="openContact()">Contact Us</button>
                <button onclick="openSecurity()">Security Center</button>
                <button onclick="openFeedback()">Give Feedback</button>
            </div>
            <hr class="footer-divider">
            <div class="footer-row-bottom">
                <img src="resources/Images/Logo.png" class="logo" alt="Logo">
                <p>&copy; 1999-2026 DigiPay, Inc. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <div id="helpModal" class="modal-overlay" style="display: none;">
        <div class="modal-content">
            <span class="close-btn" onclick="closeHelp()">&times;</span>
            <h2>Help Center</h2>
            <p>How can we assist you today?</p>
            <div class="search-container">
                <select id="helpCategory" class="help-dropdown">
                    <option value="general">General Inquiry</option>
                    <option value="profile">Profile & Security</option>
                    <option value="transfer">Money Transfer</option>
                    <option value="issue">Report an Issue</option>
                </select>
                <button class="btn-search" onclick="executeHelpSearch()">Search</button>
            </div>
        </div>
    </div>

    <div id="contactModal" class="modal-blur-bg" style="display: none;">
        <div class="modal-content">
            <span class="close-btn" onclick="closeContact()">&times;</span>
            <h2>Contact Us</h2>
            <div class="method" onclick="startCall()"><i class="fas fa-phone"></i><p>Call Support</p></div>
            <div class="method" onclick="openChat()"><i class="fas fa-comments"></i><p>Live Chat</p></div>
        </div>
    </div>

    <div id="aiChatbot" class="chat-window" style="display: none;">
        <div class="chat-header">
            <span>DigiPay AI Assistant</span>
            <button onclick="closeChat()" class="chat-close-btn">&times;</button>
        </div>
        <div class="chat-body" id="chatBody">
            <div class="message ai-msg">Hello! I'm your DigiPay AI. How can I help you navigate your account today?</div>
        </div>
        <div class="chat-footer">
            <input type="text" id="userInput" placeholder="Type a message..." onkeypress="handleKeyPress(event)">
            <button onclick="sendMessage()"><i class="fas fa-paper-plane"></i></button>
        </div>
    </div>

    <div id="securityModal" class="modal-blur-bg" style="display: none;">
        <div class="modal-content" style="background: #001c3d;">
            <span class="close-btn" onclick="closeSecurity()">&times;</span>
            <i class="fas fa-shield-alt fa-4x" style="color: #00e5ff; margin-bottom: 15px;"></i>
            <h2>Security Center</h2>
            <p>Your account is currently <strong style="color: #28a745;">Protected</strong>.</p>
            <div class="contact-methods" style="grid-template-columns: 1fr;">
                <div class="method" onclick="runSecurityScan()" style="border-color: #00e5ff;">
                    <i class="fas fa-search-shield"></i><p>Run Security Scan</p>
                </div>
            </div>
            <p style="font-size: 12px; margin-top: 20px; opacity: 0.8;">
                Last scan: Today at <%= new java.text.SimpleDateFormat("HH:mm").format(new java.util.Date()) %>
            </p>
        </div>
    </div>

    <div id="feedbackModalOverlay" class="modal-blur-bg" style="display: none;">
        <div class="login-box feedback-container">
            <span class="close-modal" onclick="closeFeedback()">&times;</span>
            <div id="feedbackInitialContent">
                <h2>How can we help?</h2>
                <p style="color: #6c7378; margin-bottom: 20px;">Describe your problem briefly and our admin will get back to you.</p>
                <form id="feedbackForm" onsubmit="submitFeedback(event)">
                    <div class="user-box">
                        <textarea id="feedbackText" required placeholder="Type your issue here..." style="color: #333; background: #fff; width: 100%; min-height: 100px; padding: 10px; box-sizing: border-box;"></textarea>
                    </div>
                    <center><button type="submit" class="submit-btn" style="margin-top: 15px;">Send Feedback</button></center>
                </form>
            </div>
            <div id="feedbackSuccessMessage" style="display: none; padding: 20px; text-align: center;">
                <h2 style="color: #28a745; margin-bottom: 10px;">Success!</h2>
                <p style="color: #fff;">Thank you for your feedback. We will respond to you soon.</p>
            </div>
        </div>
    </div>

    <div id="callOverlay" class="modal-blur-bg" style="display: none; background: rgba(0, 28, 61, 0.95); z-index: 10000;">
        <div class="modal-content" style="background: transparent; box-shadow: none;">
            <div class="calling-animation">
                <div class="user-avatar-large"><i class="fas fa-user-tie fa-5x" style="color: white; margin-top: 20px;"></i></div>
                <h3 style="color: #ffffff; font-weight: 600; margin-bottom: 5px; font-size: 20px;">DigiPay Assistant</h3>
                <p id="callStatus" style="color: #00e5ff;">Ringing...</p>
            </div>
            <div style="margin-top: 50px;">
                <button onclick="endCall()" class="btn-end-call" style="background: #dc3545; border: none; padding: 15px; border-radius: 50%; color: white; cursor: pointer;">
                    <i class="fas fa-phone-slash fa-lg"></i>
                </button>
                <p style="margin-top: 10px; font-size: 14px; color: white;">End Call</p>
            </div>
        </div>
    </div>

    <div id="privacyModal" class="modal-blur-bg" style="display: none; z-index: 9999;">
        <div class="modal-content" style="background: #ffffff; color: #2c2e2f; text-align: left; width: 450px;">
            <div style="text-align: center; margin-bottom: 20px;"><i class="fas fa-user-shield fa-3x" style="color: #0070ba;"></i></div>
            <h2 style="color: #112b77; text-align: center;">Your Privacy Matters</h2>
            <p style="font-size: 14px; line-height: 1.6; color: #6c7378;">
                At <strong>DigiPay</strong>, we are committed to protecting your data. By continuing, you agree to our policies.
            </p>
            <div style="margin-top: 30px; text-align: center;"><button onclick="acceptPrivacy()" class="btn-blue" style="width: 100%;">Accept All & Continue</button></div>
        </div>
    </div>

    <div id="notificationModal" class="modal-blur-bg" style="display: none;">
        <div class="modal-content" style="background: #001c3d !important; border-radius: 16px; padding: 40px 24px 24px 24px; max-width: 550px; width: 90%; position: relative !important; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5); box-sizing: border-box;">
            <button type="button" onclick="closeNotificationOverlay()" style="position: absolute !important; top: 15px !important; right: 15px !important; background: rgba(255, 255, 255, 0.2) !important; border: none !important; width: 32px !important; height: 32px !important; border-radius: 50% !important; color: #ffffff !important; cursor: pointer !important; display: flex !important; align-items: center !important; justify-content: center !important; z-index: 99999 !important;">
                <i class="fas fa-times"></i>
            </button>
            <jsp:include page="notification.jsp" />
        </div>
    </div>

    <audio id="ringtone" loop>
        <source src="resources/audio/ringtone.mpeg" type="audio/mpeg">
    </audio>

    <script>
        window.addEventListener('load', function() {
            const savedImage = localStorage.getItem('userProfilePic');
            const dashboardPic = document.getElementById('dashboardProfilePic');
            if (savedImage && dashboardPic) { dashboardPic.src = savedImage; }
        });

        function openHelp() { document.getElementById('helpModal').style.display = 'block'; }
        function closeHelp() { document.getElementById('helpModal').style.display = 'none'; }
        function openContact() { document.getElementById('contactModal').style.display = 'block'; }
        function closeContact() { document.getElementById('contactModal').style.display = 'none'; }
        function openSecurity() { document.getElementById('securityModal').style.display = 'block'; }
        function closeSecurity() { document.getElementById('securityModal').style.display = 'none'; }
        function openNotificationOverlay() { document.getElementById("notificationModal").style.display = "flex"; }
        function closeNotificationOverlay() { document.getElementById("notificationModal").style.display = "none"; }
        function openFeedback() {
            document.getElementById('feedbackInitialContent').style.display = 'block';
            document.getElementById('feedbackSuccessMessage').style.display = 'none';
            document.getElementById('feedbackText').value = "";
            document.getElementById('feedbackModalOverlay').style.display = 'flex';
        }
        function closeFeedback() { document.getElementById('feedbackModalOverlay').style.display = 'none'; }

        function openChat() {
            closeContact();
            const chatBody = document.getElementById('chatBody');
            chatBody.innerHTML = "";
            const nameElement = document.getElementById('userNameDisplay');
            const userName = nameElement ? nameElement.innerText : "User";
            document.getElementById('aiChatbot').style.display = 'flex';
            setTimeout(() => {
                const aiDiv = document.createElement('div');
                aiDiv.className = 'message ai-msg';
                aiDiv.textContent = "Hello " + userName + "! How can I help you today?";
                chatBody.appendChild(aiDiv);
            }, 300);
        }
        function closeChat() {
            document.getElementById('aiChatbot').style.display = 'none';
            document.getElementById('userInput').value = "";
        }
        function handleKeyPress(event) { if (event.key === "Enter") { sendMessage(); } }

        function sendMessage() {
            const input = document.getElementById('userInput');
            const chatBody = document.getElementById('chatBody');
            if (input.value.trim() === "") return;
            const userText = input.value.toLowerCase();
            const userDiv = document.createElement('div');
            userDiv.className = 'message user-msg';
            userDiv.textContent = input.value;
            chatBody.appendChild(userDiv);
            input.value = "";
            chatBody.scrollTop = chatBody.scrollHeight;
            setTimeout(() => {
                const aiDiv = document.createElement('div');
                aiDiv.className = 'message ai-msg';
                if (userText.includes("thanks") || userText.includes("thank you")) {
                    aiDiv.textContent = "You're very welcome! Let me know if you need anything else.";
                } else if (userText.includes("profile")) {
                    aiDiv.textContent = "Click the camera icon on your avatar to modify your account details.";
                } else {
                    aiDiv.textContent = "I'm still syncing. Ask me about your 'profile' or say 'thanks'!";
                }
                chatBody.appendChild(aiDiv);
                chatBody.scrollTop = chatBody.scrollHeight;
            }, 800);
        }

        function executeHelpSearch() {
            const category = document.getElementById('helpCategory').value;
            closeHelp();
            openChat();
            const chatBody = document.getElementById('chatBody');
            const aiDiv = document.createElement('div');
            aiDiv.className = 'message ai-msg';
            if (category === "profile") {
                aiDiv.textContent = "To update your profile, click the camera icon on your avatar.";
            } else if (category === "transfer") {
                aiDiv.textContent = "Navigate to Send Money to invoke secure transfers.";
            } else {
                aiDiv.textContent = "I've alerted our technical logs. Let me know if you see an error code!";
            }
            chatBody.appendChild(aiDiv);
            chatBody.scrollTop = chatBody.scrollHeight;
        }

        function startCall() {
            closeContact();
            document.getElementById('callOverlay').style.display = 'block';
            const ringtone = document.getElementById('ringtone');
            if (ringtone) { ringtone.play().catch(e => console.log("Audio playing queued.")); }
            setTimeout(() => { document.getElementById('callStatus').textContent = "Admin is busy..."; }, 5000);
        }
        function endCall() {
            document.getElementById('callOverlay').style.display = 'none';
            const ringtone = document.getElementById('ringtone');
            if (ringtone) { ringtone.pause(); ringtone.currentTime = 0; }
            document.getElementById('callStatus').textContent = "Ringing...";
        }
        function runSecurityScan() {
            closeSecurity();
            alert("Analyzing account security details...");
            setTimeout(() => {
                openChat();
                setTimeout(() => {
                    const chatBody = document.getElementById('chatBody');
                    const aiDiv = document.createElement('div');
                    aiDiv.className = 'message ai-msg';
                    aiDiv.textContent = "Security Scan Complete! Everything looks protected.";
                    chatBody.appendChild(aiDiv);
                }, 500);
            }, 1000);
        }
        function submitFeedback(event) {
            event.preventDefault();
            document.getElementById('feedbackInitialContent').style.display = 'none';
            document.getElementById('feedbackSuccessMessage').style.display = 'block';
            setTimeout(() => { closeFeedback(); }, 3000);
        }
        window.onclick = function(event) {
            let help = document.getElementById('helpModal');
            let contact = document.getElementById('contactModal');
            let security = document.getElementById('securityModal');
            let feedback = document.getElementById('feedbackModalOverlay');
            let notification = document.getElementById('notificationModal');

            if (event.target == help) closeHelp();
            if (event.target == contact) closeContact();
            if (event.target == security) closeSecurity();
            if (event.target == feedback) closeFeedback();
            if (event.target == notification) closeNotificationOverlay();
        };
        document.getElementById('notiBellBtn').addEventListener('click', function() {
            var tray = document.getElementById('notiDropdownTray');
            tray.style.display = tray.style.display === 'none' ? 'block' : 'none';
        });
        function fetchLiveNotifications() {
            fetch('${pageContext.request.contextPath}/getNotifications')
                .then(response => response.json())
                .then(data => {
                    let container = document.getElementById('notiListContainer');
                    let badge = document.getElementById('notiBadge');
                    container.innerHTML = "";

                    if(data.unreadCount > 0) {
                        badge.innerText = data.unreadCount;
                        badge.style.display = 'block';
                    } else {
                        badge.style.display = 'none';
                    }
                    data.notifications.forEach(noti => {
                        let card = document.createElement('div');
                        card.className = "noti-card";
                        card.style = "background: #0d2744; margin-bottom: 8px; padding: 12px; border-radius: 6px; border-left: 4px solid " + (noti.type === 'SEND_MONEY' ? '#28a745' : '#ffc107');

                        card.innerHTML =
                            '<div style="color: white; font-weight: bold; margin-bottom: 4px;">' + noti.title + '</div>' +
                            '<div style="color: #a0aec0; font-size: 13px;">' + noti.message + '</div>';

                        container.appendChild(card);
                    });
                })
                .catch(err => console.error("Notification pull error: ", err));
                fetchLiveNotifications();
                setInterval(fetchLiveNotifications, 4000);
        }
        window.onload = function() {
               console.log("DigiPay Engine: Notification system initializing...");
               fetchLiveNotifications();
               setInterval(fetchLiveNotifications, 4000);
        };
        window.addEventListener('DOMContentLoaded', () => {

                const urlParams = new URLSearchParams(window.location.search);

                if (urlParams.get('cardLinked') === 'success') {

                    Swal.fire({
                        title: 'Card Linked Successfully!',
                        text: 'Your new wallet card is now ready to use for deposits.',
                        icon: 'success',
                        confirmButtonColor: '#3085d6',
                        confirmButtonText: 'Great, Thanks!'
                    }).then(() => {
                        // 4. Clean up the URL bar cleanly so refreshing doesn't keep triggering the popup
                        window.history.replaceState({}, document.title, window.location.pathname);
                    });
                }
            });
    </script>
     <div id="customSuccessModal" class="my-custom-popup" style="display:none; background: #28a745; color: white; padding: 20px; border-radius: 8px; position: fixed; top: 20px; right: 20px; z-index: 1000; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
         <h3><i class="fas fa-check-circle"></i> Request Sent!</h3>
         <p>Your request of $<span id="modalAmount"></span> has been successfully sent to <span id="modalUser"></span>.</p>
     </div>

     <%

         String reqStatus = request.getParameter("status");
         String reqAmt = request.getParameter("amt");
         String reqUser = request.getParameter("user");

         if ("success".equals(reqStatus) && reqAmt != null && reqUser != null) {
     %>
         <script>
             window.addEventListener('DOMContentLoaded', (event) => {
                 document.getElementById('modalAmount').innerText = "<%= reqAmt %>";
                 document.getElementById('modalUser').innerText = "<%= reqUser %>";

                 var modal = document.getElementById('customSuccessModal');
                 modal.style.display = 'block';

                 setTimeout(function() {
                     modal.style.display = 'none';
                 }, 4000);
             });
         </script>
     <%
         } else if ("error".equals(reqStatus)) {
             String reqErrMsg = request.getParameter("msg");
     %>
         <script>
             window.addEventListener('DOMContentLoaded', (event) => {
                 alert("Error: <%= reqErrMsg %>");
             });
         </script>
     <%
         }
     %>
     <div id="termsAgreementModal" class="agreement-overlay-backdrop" style="display: none;">
         <div class="agreement-scroll-box">
             <h3 style="color: #112b77; font-size: 20px; font-weight: 700; margin-bottom: 5px; text-align: left;">
                 <i class="fas fa-user-shield" style="color: #0070ba; margin-right: 8px;"></i> Session Terms Acceptance
             </h3>
             <p style="font-size: 13px; color: #64748b; margin: 0; text-align: left;">Please confirm your account workspace rules to access your dashboard.</p>

             <div class="terms-inner-text" style="text-align: left;">
                 <strong>1. Scope of Digital Wallet Services</strong><br>
                 By accessing the DigiPay application profile workspace, you authorize the secure linkage of ledger routing states for matching transfer balances. Processing rules strictly limit personal aggregate distributions within set local limits.<br><br>

                 <strong>2. Identity and Security Integrity</strong><br>
                 Account parameters associated with <strong>muskan@gmail.com</strong> are strictly linked to your unique hardware session footprint. Sharing verified profile access credentials violates system protections.<br><br>

                 <strong>3. Transaction Ledger Processing</strong><br>
                 All wallet adjustments made during active sessions are irreversible once confirmed. Transaction history logs are safely recorded under standard operational protocols.
             </div>

             <label class="checkbox-container" style="text-align: left;">
                 <input type="checkbox" id="agreeCheckCheckbox" onclick="evaluateCheckboxStatus()">
                 <span>I, <strong>Muskan Mishra</strong>, acknowledge that I have read, understood, and accept these operational Terms and Privacy conditions.</span>
             </label>

             <div style="display: flex; gap: 12px; justify-content: flex-end;">
                 <button onclick="handleRejection()" class="btn-outline" style="border-radius: 8px; padding: 10px 20px; font-size: 13px; border: 1px solid #cbd5e1; color: #64748b; background: transparent; cursor: pointer;">Decline</button>
                 <button id="submitAgreementBtn" onclick="acceptSystemTerms()" class="btn-blue" style="border-radius: 8px; padding: 10px 24px; font-size: 13px; opacity: 0.5; cursor: not-allowed;" disabled>
                     Accept & Proceed
                 </button>
             </div>
         </div>
     </div>

     <script>

     function evaluateCheckboxStatus() {
         const isChecked = document.getElementById("agreeCheckCheckbox").checked;
         const acceptBtn = document.getElementById("submitAgreementBtn");

         if (acceptBtn) {
             acceptBtn.disabled = !isChecked;
             acceptBtn.style.opacity = isChecked ? "1" : "0.5";
             acceptBtn.style.cursor = isChecked ? "pointer" : "not-allowed";
         }
     }


     function acceptSystemTerms() {
         const complianceOverlay = document.getElementById("termsAgreementModal");
         if (complianceOverlay) {
             complianceOverlay.style.display = "none";

             sessionStorage.setItem("terms_accepted_session", "true");
         }
     }


     function handleRejection() {
         alert("Access requires active terms compliance. Redirecting to login session gateway.");
         window.location.href = "logout.jsp";
     }


     document.addEventListener("DOMContentLoaded", function() {
         const complianceOverlay = document.getElementById("termsAgreementModal");


         if (sessionStorage.getItem("terms_accepted_session") !== "true") {
             if (complianceOverlay) {
                 complianceOverlay.style.display = "flex";
             }
         }
     });
     </script>
</body>
</html>