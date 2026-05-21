<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/14/2026
  Time: 4:30 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%

    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <title>DigiPay - Logged Out</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
            background-color: #eee;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            color: #080707;
        }
        .logout-container {
            text-align: center;
            background: #0070ba;
            padding: 50px;
            border-radius: 20px;
            border: 1px solid #08083c;
            box-shadow: 0 10px 30px rg
        }
        .icon-circle {
            width: 80px; height: 80px;
            background: #0070ba;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 20px;
        }
        h2 { margin-bottom: 10px; }
        p { color: #b0b0b0; margin-bottom: 30px; }
        .btn-return {
            background-color: #00e5ff;
            color: #001c3d;
            text-decoration: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-return:hover {
            background-color: white;
            box-shadow: 0 0 15px #00e5ff;
        }
    </style>
</head>
<body>

    <div class="logout-container">
        <div class="icon-circle">
            <i class="fas fa-sign-out-alt fa-2x"></i>
        </div>
        <h2>You have been logged out</h2>
        <p>Thank you for using DigiPay. Your session is now secure.</p>

        <br><br>

        <a href="login.jsp" class="btn-return">Login Again</a>
    </div>

    <script>

        setTimeout(() => {
            window.location.href = "login.jsp";
        }, 5000);
    </script>
</body>
</html>