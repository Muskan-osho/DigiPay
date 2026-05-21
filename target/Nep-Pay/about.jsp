<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/14/2026
  Time: 5:57 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>About DigiPay | Global Financial Solutions</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="style.css">
    <style>

        body {
            font-family: 'Helvetica Neue', Arial, sans-serif;
            margin: 0;

        }


        .about-hero {
            background: linear-gradient(135deg, #112b77, #0070ba);
            color: white;
            padding: 100px 20px;
            text-align: center;
        }
        .about-hero h1 { font-size: 48px; margin-bottom: 20px; color: white !important; }
        .about-hero p { font-size: 20px; opacity: 0.9; max-width: 800px; margin: 0 auto; color: white !important; }


        .stats-container {
            display: flex;
            justify-content: center;
            gap: 50px;
            margin-top: -50px;
            padding: 0 20px;
        }

        .stat-card {

            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 200px;
            text-align: center;
        }

        .stat-card h3 {

            font-size: 32px;
            margin: 10px 0;
        }


        .content-section {
            max-width: 1000px;
            margin: 80px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 50px;
            align-items: center;
        }

        .content-text h2 {
            font-size: 32px;
        }

        .content-text p {
            line-height: 1.8;
        }

        .image-placeholder {
            background: #e5e7eb;
            border-radius: 20px;
            height: 300px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #9ca3af;
            font-weight: bold;
        }
        .footer-cta {

            padding: 60px 20px;
            text-align: center;
        }

        .btn-main {
            background: #0070ba;
            color: white !important;
            padding: 15px 40px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: bold;
        }
        .about-hero {
            background: linear-gradient(135deg, #0070ba 0%, #1546a0 100%);
            padding: 100px 20px 160px 20px; /* Extra bottom padding to provide space for the overlap */
            text-align: center;
            color: white;
        }
        .stats-container {
            display: flex;
            justify-content: center;
            gap: 30px;
            max-width: 1100px;
            margin: -80px auto 50px
            padding: 0 20px;
            position: relative;
            z-index: 10;
        }
        .stat-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 16px;
            flex: 1;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1); /* Soft shadow for depth */
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card h3 {
            font-size: 36px;
            color: #0070ba;
            margin-bottom: 10px;
        }

        .stat-card p {
            color: #6c7378;
            font-weight: 500;
        }
        .logo {
            height: 40px;
            width: auto;
            display: flex;
            align-items: center;
            text-decoration: none;
        }
        .about-actions-row {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 20px;
            margin: 40px auto;
            width: 100%;
            max-width: 600px;
            padding: 0 20px;
            box-sizing: border-box;
        }

        .btn-about-secondary,
        .btn-about-primary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 12px 36px;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            white-space: nowrap;
            transition: all 0.2s ease-in-out;
            cursor: pointer;
            flex: 1;
            max-width: 180px;
        }

        .btn-about-primary {
            background-color: #0070ba;
            color: #ffffff;
            border: 2px solid #0070ba;
            box-shadow: 0 4px 12px rgba(0, 112, 186, 0.15);
        }

        .btn-about-primary:hover {
            background-color: #004499;
            border-color: #004499;
            transform: translateY(-2px);
        }

        .btn-about-secondary {
            background-color: transparent;
            color: #0070ba;
            border: 2px solid #0070ba;
        }

        .btn-about-secondary:hover {
            background-color: #f4f7fc;
            transform: translateY(-2px);
        }

        .btn-about-primary:active,
        .btn-about-secondary:active {
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <nav class="navbar-about">
       <a href="welcome.jsp" class="logo">
           <div style="display: flex; align-items: center; gap: 15px;">
                 <img src="resources/Images/Logo.png" alt="DIGI PAY" style="height: 40px; width: auto;">
           </div>
       </a>
    </nav>
    <section class="about-hero">
        <h1>Moving money across the globe.</h1>
        <p>DigiPay was founded with a simple mission: to make financial services accessible, secure, and instant for everyone, everywhere.</p>
    </section>

    <div class="stats-container">
        <div class="stat-card"><h3>400M+</h3><p>Active Users</p></div>
        <div class="stat-card"><h3>200+</h3><p>Countries</p></div>
        <div class="stat-card"><h3>25</h3><p>Currencies</p></div>
    </div>

    <section class="content-section">
        <div class="content-text">
            <h2>Our Story</h2>
            <p>Since 1999, we've been at the forefront of the digital payment revolution. We believe that whether you're sending money to a friend in Inaruwa or a business in New York, the experience should be seamless.</p>
            <p>With DigiPay.me, we've taken that one step further by creating personal payment links that remove the friction of traditional banking.</p>
        </div>
        <div class="image-placeholder"><i class="fas fa-history fa-5x"></i></div>
    </section>

    <section class="content-section" style="direction: rtl;">
        <div class="content-text" style="direction: ltr;">
            <h2>Security First</h2>
            <p>Your security is our top priority. We use industry-leading encryption and 24/7 fraud monitoring to keep your transactions safe. Every transaction is protected, so you can pay with peace of mind.</p>
        </div>
        <div class="image-placeholder"><i class="fas fa-user-shield fa-5x" style="color: var(--primary-blue);"></i></div>
    </section>

    <div class="footer-cta">
        <h2>Ready to get started?</h2>
        <p style="margin-bottom: 30px;">Join millions of users and experience the safer way to pay.</p>
        <a href="login.jsp" class="btn-main">Get Started Now</a>
        <br><br>
        <div class="footer-cta">
                <div class="qr-container" style="margin-top: 40px; border-top: 1px solid #ddd; padding-top: 30px;">
                    <p style="color: #666; font-size: 14px;">Share this page</p>
                    <img id="qr-code-img"
                         src="resources/Images/DGQR.png"
                         alt="QR Code"
                         style="width: 40px !important; height: 40px !important; display: inline-block; vertical-align: middle; border-radius: 4px;">
                    <br><br>
                    <br>
                    <a href="..." download="DigiPay_QR.png" style="...">
                       <i class="fas fa-download"></i> Download QR Code
                    </a>
                </div>
            </div>
    </div>
    <div class="about-actions-row">

        <a href="${pageContext.request.contextPath}/welcome.jsp" class="btn-about-secondary">
            &larr; Back
        </a>

        <a href="${pageContext.request.contextPath}/signup.jsp" class="btn-about-primary">
            Try Now
        </a>

    </div>


</body>
</html>
