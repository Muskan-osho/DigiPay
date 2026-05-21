<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/14/2026
  Time: 8:23 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%

    if (session.getAttribute("user_name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String loggedInUser = (String) session.getAttribute("user_name");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Request Money | DigiPay</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-blue: #0070ba;
            --dark-blue: #003087;
            --light-bg: #f5f7fa;
            --text-color: #2c2e2f;
        }
        body {
            font-family: 'Helvetica Neue', Arial, sans-serif;
            background-color: var(--light-bg);
            margin: 0;
            color: var(--text-color);
        }


        .request-container {
            max-width: 500px;
            margin: 60px auto;
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            border: 1px solid #e5e7eb;
        }

        .header-section { text-align: center; margin-bottom: 30px; }
        .header-section i { color: var(--primary-blue); margin-bottom: 10px; }
        .header-section h2 { margin: 0; color: var(--dark-blue); font-size: 26px; }
        .header-section p { color: #6c7378; margin-top: 5px; font-size: 14px; }


        .form-group { margin-bottom: 20px; position: relative; }
        .form-group label { display: block; font-weight: bold; margin-bottom: 8px; font-size: 14px; color: #333; }

        .input-wrapper { position: relative; display: flex; align-items: center; }
        .input-wrapper i { position: absolute; left: 15px; color: #9ca3af; }

        .form-control {
            width: 100%;
            padding: 14px 14px 14px 45px;
            border: 1px solid #d1d5db;
            border-radius: 25px;
            font-size: 15px;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            outline: none;
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 3px rgba(0, 112, 186, 0.15);
        }


        .currency-symbol { position: absolute; left: 20px; font-weight: bold; color: var(--dark-blue); font-size: 18px; }
        .amount-input { padding-left: 40px !important; font-size: 20px; font-weight: bold; color: var(--dark-blue); }

        .btn-submit {
            background: var(--primary-blue);
            color: white;
            border: none;
            width: 100%;
            padding: 15px;
            border-radius: 25px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            margin-top: 15px;
            transition: background 0.2s;
        }
        .btn-submit:hover { background: var(--dark-blue); }

        .back-link { text-align: center; margin-top: 20px; }
        .back-link a { color: var(--primary-blue); text-decoration: none; font-weight: bold; font-size: 14px; }
        .back-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <div class="request-container">
        <div class="header-section">
            <i class="fas fa-hand-holding-usd fa-3x"></i>
            <h2>Request Money</h2>
            <p>Ask another DigiPay user for a payment</p>
        </div>

        <form action="processRequest" method="POST" onsubmit="return validateForm();">

            <div class="form-group">
                <label for="payer">Request from (User Email)</label>
                <div class="input-wrapper">
                    <i class="fas fa-user"></i>
                    <input type="email" id="payer" name="payerEmail" class="form-control" placeholder="e.g., john@gmail.com" required>
                </div>
            </div>

            <div class="form-group">
                <label for="amount">Amount</label>
                <div class="input-wrapper">
                    <span class="currency-symbol">$</span>
                    <input type="number" id="amount" name="amount" class="form-control amount-input" placeholder="0.00" step="0.01" min="1" required>
                </div>
            </div>

            <div class="form-group">
                <label for="note">Note (Optional)</label>
                <div class="input-wrapper">
                    <i class="fas fa-comment-alt"></i>
                    <input type="text" id="note" name="note" class="form-control" placeholder="What is this request for?">
                </div>
            </div>

            <button type="submit" class="btn-submit">Send Request</button>
        </form>

        <div class="back-link">
            <a href="home.jsp"><i class="fas fa-arrow-left"></i> Back to Home</a>
        </div>
    </div>

    <script>
        function validateForm() {
            var amount = document.getElementById("amount").value;
            if (amount <= 0) {
                alert("Please enter a valid amount greater than 0.");
                return false;
            }
            return true;
        }
    </script>

</body>
</html>