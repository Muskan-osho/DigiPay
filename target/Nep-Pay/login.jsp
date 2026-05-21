<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/12/2026
  Time: 4:17 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Log In - DigiPay</title>
    <link rel="stylesheet" href="css/welcome.css">
    <style>
        .login-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 80vh;
            background-color: #f5f7fa;
        }
        .login-box {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        .login-box h2 { margin-bottom: 25px; color: #003087; }
        .login-box input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #d1d1d1;
            border-radius: 5px;
        }
        .btn-login {
            background-color: #0070ba;
            color: white;
            border: none;
            padding: 14px;
            width: 100%;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 15px;
        }
        .btn-login:hover { background-color: #005ea6; }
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
        .btn-about-secondary{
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
        .btn-about-secondary {
           background-color: transparent;
           color: #0070ba;
           border: 2px solid #0070ba;
        }
        .btn-about-secondary:hover {
           background-color: #f4f7fc;
           transform: translateY(-2px);
        }
    </style>
</head>
<body style="margin: 0; padding: 0; background-color: #f5f7fa; font-family: sans-serif;">
    <!-- Main wrapper to center everything -->
    <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: 100vh; width: 100%;">

        <!-- Logo Container: Controls the giant image -->
        <div style="margin-bottom: 20px; text-align: center;">
            <img src="resources/Images/Logo.png" alt="DigiPay" style="max-width: 250px; height: auto; display: block;">
        </div>

        <div style="background: white;
                    padding: 50px 40px;
                    border-radius: 15px;
                    box-shadow: 0 4px 25px rgba(0,0,0,0.1);
                    width: 100%;
                    max-width: 400px;
                    text-align: center;">

            <h2 style="color: #003087; margin-bottom: 30px; font-size: 24px;">Log In</h2>
            <%
                    String msg = request.getParameter("msg");
                    if(msg != null) {
                %>
                    <div style="background: #fdf6b2; color: #723b10; border: 1px solid #f3ebad; padding: 12px; border-radius: 8px; text-align: center; margin-bottom: 20px; font-size: 14px; font-weight: 500;">
                        <i class="fa-solid fa-circle-info"></i> <%= msg %>
                    </div>
                <% } %>

            <form action="LoginServlet" method="POST">
                <input type="text" id="email" name="email" placeholder="Email address" required
                       style="width: 100%; padding: 14px; margin-bottom: 15px; border: 1px solid #d1d1d1; border-radius: 5px; box-sizing: border-box;">

                <input type="password" id="password" name="password" placeholder="Password" required
                       style="width: 100%; padding: 14px; margin-bottom: 20px; border: 1px solid #d1d1d1; border-radius: 5px; box-sizing: border-box;">

                <button type="submit"
                        style="width: 100%; padding: 14px; background-color: #0070ba; color: white; border: none; border-radius: 25px; font-weight: bold; font-size: 16px; cursor: pointer;">
                    Log In
                </button>
            </form>

            <p style="margin-top: 25px; font-size: 15px; color: #666;">
                New to DigiPay? <a href="signup.jsp" style="color: #0070ba; text-decoration: none; font-weight: 500;">Sign Up</a>
            </p>
            </div>

            </div>

            <script>

                console.log("DigiPay Form Ready for Database Authentication Pipeline.");
            </script>

            <p style="margin-top: 25px; font-size: 15px; color: #666;">
                New to DigiPay? <a href="signup.jsp" style="color: #0070ba; text-decoration: none; font-weight: 500;">Sign Up</a>
            </p>
        </div>

    </div>
    <script>
        function handleLogin(event) {
            const enteredPass = document.getElementById('password').value;
            const updatedPass = localStorage.getItem('savedPassword');

            if (updatedPass && enteredPass !== updatedPass) {
                alert("Incorrect password. Please use your new password.");
                event.preventDefault();
                return false;
            }
        }

        function validateLogin() {

                const enteredEmail = document.getElementById('email').value;
                const enteredPass = document.getElementById('password').value;


                const currentActivePassword = localStorage.getItem('savedPassword') || "admin123";


                if (enteredPass === currentActivePassword) {
                    console.log("Login Successful locally.");
                    return true; // This allows the form to send data to LoginServlet
                } else {
                    alert("Incorrect password! If you recently changed it, please use the new one.");
                    return false; // This STOPS the form from submitting
                }
        }


    </script>
    <div class="about-actions-row">
            <a href="${pageContext.request.contextPath}/welcome.jsp" class="btn-about-secondary">
                &larr; Back
            </a>
    </div>
</body>
</html>
