<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/14/2026
  Time: 6:09 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%

    if (session.getAttribute("user_name") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("user_name");
%>
<!DOCTYPE html>
<html>
<head>
    <title>DigiPay Secure Checkout</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --digi-blue: #0070ba; --dark-blue: #003087; --text-gray: #6c7378; }
        body { font-family: 'Helvetica Neue', Arial, sans-serif; background: #f5f7fa; margin: 0; padding: 0; color: #2c2e2f; }


        .checkout-header { background: white; padding: 15px 0; border-bottom: 1px solid #e5e5e5; text-align: center; }
        .checkout-header img { height: 32px; }

        .checkout-container { max-width: 850px; margin: 40px auto; display: grid; grid-template-columns: 1.2fr 1fr; gap: 30px; padding: 0 20px; }


        .payment-box { background: white; padding: 30px; border-radius: 12px; border: 1px solid #e5e5e5; }
        .payment-box h2 { color: var(--dark-blue); font-size: 20px; margin-top: 0; margin-bottom: 20px; }

        .user-welcome { background: #f0f5ff; padding: 15px; border-radius: 8px; margin-bottom: 25px; font-size: 14px; border-left: 4px solid var(--digi-blue); }

        .balance-wallet { border: 1px solid var(--digi-blue); padding: 20px; border-radius: 8px; background: #fafafa; display: flex; align-items: center; justify-content: space-between; }
        .wallet-info { display: flex; align-items: center; gap: 15px; }
        .wallet-info i { color: var(--digi-blue); }


        .summary-box { background: #fff; padding: 30px; border-radius: 12px; border: 1px solid #e5e5e5; height: fit-content; }
        .summary-box h3 { margin-top: 0; color: #2c2e2f; border-bottom: 1px solid #eee; padding-bottom: 15px; }
        .item-row { display: flex; justify-content: space-between; margin: 15px 0; font-size: 15px; color: var(--text-gray); }
        .total-row { display: flex; justify-content: space-between; font-weight: bold; font-size: 18px; border-top: 1px solid #eee; padding-top: 15px; margin-top: 15px; color: #111; }

        .btn-pay { background: var(--digi-blue); color: white; border: none; width: 100%; padding: 15px; border-radius: 25px; font-weight: bold; font-size: 16px; cursor: pointer; margin-top: 25px; transition: background 0.2s; }
        .btn-pay:hover { background: var(--dark-blue); }

        .secure-footer { text-align: center; font-size: 12px; color: var(--text-gray); margin-top: 20px; }
        .btn-checkout-link {
            display: inline-block;
            border: 1px solid #003087;
            color: #003087;
            background: transparent;
            padding: 12px 35px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
            transition: 0.3s;
        }
        .btn-checkout-link:hover {
            background: #f0f5ff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }
    </style>
</head>
<body>

    <header class="checkout-header">
        <strong style="font-size: 24px; color: var(--digi-blue); font-weight: bold;"><i class="fas fa-shield-alt"></i> DIGIPAY SECURE CHECKOUT</strong>
    </header>

    <div class="checkout-container">

        <div class="payment-box">
            <h2>Choose how to pay</h2>

            <div class="user-welcome">
                <i class="fas fa-user-circle"></i> Logged in as <strong><%= username %></strong>
            </div>

            <div class="balance-wallet">
                <div class="wallet-info">
                    <i class="fas fa-wallet fa-2x"></i>
                    <div>
                        <strong style="display: block; font-size: 15px;">DigiPay Balance</strong>
                        <span style="font-size: 13px; color: var(--text-gray);">Instant payments, no extra fees</span>
                    </div>
                </div>
                <div style="font-weight: bold; font-size: 16px; color: #28a745;">Available</div>
            </div>

            <button class="btn-pay" onclick="processCheckout()">Complete Purchase</button>

            <div class="secure-footer">
                <i class="fas fa-lock"></i> Buyer Protection: Your eligible purchase is fully covered.
            </div>
        </div>

        <div class="summary-box">
            <h3>Order Summary</h3>
            <div class="item-row">
                <span>Global Merchant Item</span>
                <strong>$49.99</strong>
            </div>
            <div class="item-row">
                <span>Shipping & Handling</span>
                <span style="color: #28a745; font-weight: bold;">FREE</span>
            </div>
            <div class="item-row">
                <span>Tax</span>
                <strong>$0.00</strong>
            </div>

            <div class="total-row">
                <span>Total to Pay:</span>
                <span style="color: var(--dark-blue);">$49.99</span>
            </div>
        </div>

    </div>

    <script>
        function processCheckout() {
            alert("Processing secure checkout... Authorized via DigiPay Secure Token.");

            window.location.href = "welcome.jsp?paymentStatus=success";
        }
    </script>

</body>
</html>
