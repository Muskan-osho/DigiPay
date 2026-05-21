<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Log In - PayPal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="login-container">
        <div class="logo">Pay<span>Pal</span></div>

        <form action="LoginServlet" method="post">
            <input type="email" name="email" placeholder="Email or mobile number" required>
            <input type="password" name="password" placeholder="Enter your password" required>

            <a href="#" class="forgot-password">Forgot password?</a>

            <button type="submit" class="btn-login">Log In</button>
        </form>

        <div class="divider"><span>or</span></div>

        <a href="signup.jsp" class="btn-signup">Sign Up</a>
    </div>
</body>
</html>