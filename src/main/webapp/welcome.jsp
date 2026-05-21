<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DigiPay: Pay, Send Money and Accept Payments</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/welcome.css">
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">

            <a href="welcome.jsp" class="logo">
                <img src="resources/Images/Logo.png" id="brand-logo" alt="DIGIPAY Logo">
                <img src="resources/Images/DGQR.png" alt="QR" style="height: 30px; margin-left: 10px;">
            </a>

            <div class="nav-links">
                <a href="login.jsp" class="btn-outline">Log In</a>
                <a href="signup.jsp" class="btn-solid">Sign Up</a>
            </div>

        </div>
    </nav>

    <header class="hero">
        <video autoplay muted loop playsinline id="bg-video">
            <%-- Updated to relative path --%>
            <source src="resources/Images/14209be516fa515f67b351b20bc84be5 (1).mp4" type="video/mp4">
        </video>
        <div class="hero-content">
            <h1>The safer, easier way to pay.</h1>
            <p>Join more than 400 million people around the world using DigiPay.</p>
            <a href="signup.jsp" class="btn-outline">Get Started</a>
        </div>
    </header>

    <section class="feature-row-centered">
        <div class="feature-media-container">

            <video autoplay muted loop playsinline class="feature-video">
                <source src="resources/Images/sendmoney.mp4" type="video/mp4">

            </video>
        </div>
        <div class="feature-text-centered">
            <h2>Send payments your way.</h2>
            <p>You can pay for goods and services conveniently, from shopping at local businesses to paying individuals for projects.</p>
            <a href="login.jsp" class="btn-outline-dark">Login Now</a>
        </div>
    </section>

    <section class="feature-row-centered alt-bg">
        <div class="feature-media-container">
            <video autoplay muted loop playsinline class="feature-video">
                <source src="resources/Images/onlinecheckout.mp4" type="video/mp4">
            </video>
        </div>
        <div class="checkout-section">
            <h2>Simplified online checkout.</h2>
            <p>Shop with your account at millions of brands worldwide...</p>
            <a href="checkout.jsp" class="btn-checkout-link">Check Out Now</a>
        </div>
    </section>

    <section class="feature-row-centered">
        <div class="feature-media-container">
            <video autoplay muted loop playsinline class="feature-video">
                <source src="resources/Images/PaidLink (2).mp4" type="video/mp4">
            </video>
        </div>
        <div class="info-section">
            <h2>Get paid quickly with a link.</h2>
            <p>Your personalized DigiPay.Me link simplifies getting paid.</p>
            <a href="about.jsp" class="btn-outline-dark">Learn more about DigiPay.me</a>
        </div>
    </section>
    <section class="feature-row-centered alt-bg">
        <div class="feature-text-centered">
            <h2>Join the millions around the world who love DigiPay.</h2>
            <p>Spend, send, and manage your transactions with ease all in one place.</p>
        </div>
    </section>
<footer class="main-footer">
        <div class="footer-logo">
          <img src="resources/Images/Logo.png" alt="Logo" style="height: 30px;">
        </div>
        <p class="copyright">© 1999–2026 DigiPay. All rights reserved.</p>
</footer>
</body>
</html>