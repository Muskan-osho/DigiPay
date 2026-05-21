<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/13/2026
  Time: 10:01 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Link a Card - DigiPay</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body { font-family: 'Helvetica Neue', Arial, sans-serif; background-color: #f5f7fa; margin: 0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); width: 100%; max-width: 450px; text-align: center; }
        .logo { height: 40px; margin-bottom: 20px; }
        h1 { font-size: 24px; color: #112b77; margin-bottom: 10px; }
        p { color: #6c7378; margin-bottom: 30px; }

        .form-group { text-align: left; margin-bottom: 20px; }
        label { display: block; font-weight: bold; margin-bottom: 8px; color: #2c2e2f; font-size: 14px; }
        input { width: 100%; padding: 12px; border: 1px solid #cbd2d6; border-radius: 5px; font-size: 16px; box-sizing: border-box; }
        input:focus { border-color: #0070ba; outline: none; }

        .row { display: flex; gap: 15px; }
        .btn-link { background-color: #0070ba; color: white; border: none; padding: 14px; border-radius: 25px; width: 100%; font-size: 16px; font-weight: bold; cursor: pointer; margin-top: 10px; }
        .btn-link:hover { background-color: #005ea6; }
        .cancel-link { display: block; margin-top: 20px; color: #0070ba; text-decoration: none; font-size: 14px; }
    </style>
</head>
<body>
    <div class="container">
        <img src="resources/Images/Logo.png" alt="DigiPay" class="logo">
        <h1>Link a card</h1>
        <p>Keep your financial details secure.</p>

        <form action="${pageContext.request.contextPath}/LinkCardServlet" method="POST">
            <div class="form-group">
                <label>Credit card number</label>
                <input type="text" name="cardNumber" placeholder="0000 0000 0000 0000" maxlength="19" required>
            </div>

            <div class="form-group">
                <label>Card type</label>
                <select name="cardType" style="width: 100%; padding: 12px; border: 1px solid #cbd2d6; border-radius: 5px;">
                    <option value="Visa">Visa</option>
                    <option value="Mastercard">Mastercard</option>
                    <option value="American Express">American Express</option>
                </select>
            </div>

            <div class="row">
                <div class="row">
                    <div class="form-group" style="flex: 2;">
                        <label>Expiration date</label>
                        <div style="display: flex; gap: 10px;">

                            <select name="expiryMonth" style="flex: 1; padding: 12px; border: 1px solid #cbd2d6; border-radius: 5px; background: white;">
                                <option value="" disabled selected>MM</option>
                                <option value="01">01 - Jan</option>
                                <option value="02">02 - Feb</option>
                                <option value="03">03 - Mar</option>
                                <option value="04">04 - Apr</option>
                                <option value="05">05 - May</option>
                                <option value="06">06 - Jun</option>
                                <option value="07">07 - Jul</option>
                                <option value="08">08 - Aug</option>
                                <option value="09">09 - Sep</option>
                                <option value="10">10 - Oct</option>
                                <option value="11">11 - Nov</option>
                                <option value="12">12 - Dec</option>
                            </select>

                            <select name="expiryYear" style="flex: 1; padding: 12px; border: 1px solid #cbd2d6; border-radius: 5px; background: white;">
                                <option value="" disabled selected>YY</option>
                                <option value="26">2026</option>
                                <option value="27">2027</option>
                                <option value="28">2028</option>
                                <option value="29">2029</option>
                                <option value="30">2030</option>
                                <option value="31">2031</option>
                                <option value="32">3202</option>
                            </select>

                        </div>
                    </div>

                    <div class="form-group" style="flex: 1;">
                        <label>Security code</label>
                        <input type="password" name="cvv" placeholder="CVV" maxlength="4" required>
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-link">Link Card</button>
            <a href="home.jsp" class="cancel-link">Cancel</a>
        </form>
</body>
</html>