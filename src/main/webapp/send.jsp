<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("user_name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String name = (String) session.getAttribute("user_name");
%>
<!DOCTYPE html>
<html>
<head>
    <title>DigiPay - Send Money</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { font-family: 'Helvetica Neue', Arial; background-color: #f5f7fa; margin: 0; color: #2c2e2f; }
        .transfer-container { max-width: 600px; margin: 50px auto; background: white; padding: 40px; border-radius: 15px; border: 1px solid #e5e5e5; }
        h1 { color: #112b77; font-size: 24px; margin-bottom: 30px; }

        .form-group { margin-bottom: 20px; }
        label { display: block; font-weight: bold; margin-bottom: 8px; color: #112b77; }
        input, select { width: 100%; padding: 12px; border: 1px solid #dcdfe2; border-radius: 8px; box-sizing: border-box; font-size: 16px; }

        /* Global Toggle */
        .global-option { background: #f0f5ff; padding: 15px; border-radius: 10px; border: 1px solid #0070ba; margin: 20px 0; display: flex; align-items: center; justify-content: space-between; }
        .switch { position: relative; display: inline-block; width: 50px; height: 24px; }
        .switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; top: 0; left: 0; right: 0; bottom: 0; background-color: #ccc; transition: .4s; border-radius: 34px; }
        .slider:before { position: absolute; content: ""; height: 16px; width: 16px; left: 4px; bottom: 4px; background-color: white; transition: .4s; border-radius: 50%; }
        input:checked + .slider { background-color: #0070ba; }
        input:checked + .slider:before { transform: translateX(26px); }

        /* Card Section (Hidden by default) */
        #creditCardSection { display: none; margin-top: 20px; border-top: 1px dashed #ccc; padding-top: 20px; }
        .card-inputs { display: grid; grid-template-columns: 2fr 1fr; gap: 10px; }

        .btn-send { background: #0070ba; color: white; border: none; width: 100%; padding: 15px; border-radius: 25px; font-weight: bold; font-size: 18px; cursor: pointer; margin-top: 20px; transition: 0.3s; }
        .btn-send:hover { background: #005ea6; transform: translateY(-2px); }
        .back-link { display: block; text-align: center; margin-top: 20px; color: #0070ba; text-decoration: none; font-size: 14px; }
    .btn-blue-outline {
        background-color: transparent;
        color: #0070ba;
        border: 2px solid #0070ba;
        padding: 10px 30px;
        border-radius: 25px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-blue-outline:hover {
        background-color: #0070ba;
        color: white;
    }
    </style>
</head>
<body>

<div class="transfer-container">
    <h1><i class="fas fa-paper-plane"></i> Send Money</h1>

    <form action="processTransfer" method="POST">
        <div class="form-group">
            <label>Recipient Email or Phone</label>
            <input type="text" name="receiverEmail" placeholder="Enter email or name" required>
        </div>

        <div class="form-group">
            <label>Amount (USD)</label>
            <input type="number" name="amount" placeholder="0.00" step="0.01" required>
        </div>

        <div class="global-option">
            <div>
                <strong style="color: #112b77;"><i class="fas fa-globe"></i> Global Transaction</strong>
                <p style="font-size: 12px; margin: 0; color: #6c7378;">Use Credit Card for international speed</p>
            </div>
            <label class="switch">
                <input type="checkbox" id="globalToggle" onclick="toggleCardSection()">
                <span class="slider"></span>
            </label>
        </div>

        <div id="creditCardSection" style="display: none;"> <div class="form-group">
                <label>Card Number</label>
                <input type="text" placeholder="1234 5678 9101 1121">
            </div>
            <div class="card-inputs">
                <div class="form-group">
                    <label>Expiry Date</label>
                    <input type="text" placeholder="MM/YY">
                </div>
                <div class="form-group">
                    <label>CVV</label>
                    <input type="password" placeholder="***">
                </div>
            </div>
        </div>

        <button type="submit" class="btn-send">Confirm Transfer</button>
        <a href="home.jsp" class="back-link">Cancel and return to home</a>
    </form>
</div>

<script>
    function toggleCardSection() {
        const checkBox = document.getElementById("globalToggle");
        const cardSection = document.getElementById("creditCardSection");
        const sendBtn = document.querySelector(".btn-send");

        if (checkBox.checked == true) {
            cardSection.style.display = "block";
            sendBtn.innerHTML = '<i class="fas fa-shield-alt"></i> Pay Securely with Card';
            sendBtn.style.background = "#28a745";
        } else {
            cardSection.style.display = "none";
            sendBtn.innerHTML = "Confirm Transfer";
            sendBtn.style.background = "#0070ba";
        }
    }
</script>

</body>
</html>