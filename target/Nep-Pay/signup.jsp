<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Sign Up - DigiPay</title>
    <link rel="stylesheet" href="css/welcome.css">
    <style>
        .auth-page-wrapper {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            background-color: #f5f7fa;
            padding: 20px;
        }

        .logo-container {
            margin-bottom: 20px;
        }

        .logo-container img {
            max-width: 280px;
            height: auto;
        }

        .signup-box {
            background: #ffffff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        .signup-box h2 {
            color: #003087;
            margin-bottom: 25px;
            font-size: 24px;
        }

        .signup-box input {
            width: 100%;
            padding: 12px;
            margin-bottom: 4px;
            border: 1px solid #d1d1d1;
            border-radius: 5px;
            box-sizing: border-box;
        }

        .btn-login {
            background-color: #003087;
            color: white;
            border: none;
            padding: 14px;
            width: 100%;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            font-size: 16px;
            margin-top: 10px;
        }

        .btn-login:hover {
            background-color: #001e54;
        }

        /* Design-preserving error styles */
        .form-group {
            text-align: left;
            margin-bottom: 8px;
        }

        .error-msg {
            color: #d93025;
            font-size: 11px;
            display: block;
            min-height: 14px;
            margin-bottom: 4px;
            font-weight: 500;
        }
    </style>
</head>
<body>

    <div class="auth-page-wrapper">
        <div class="logo-container">
            <img src="resources/Images/Logo.png" alt="DigiPay Logo">
        </div>

        <div class="signup-box">
            <h2>Create your account</h2>
           <form action="RegisterServlet" method="post" onsubmit="return validateForm(event)">

               <div class="form-group">
                   <input type="text" id="name" name="fullname" placeholder="Full Name">
                   <span id="nameError" class="error-msg"></span>
               </div>

               <div class="form-group">
                   <input type="email" id="email" name="email" placeholder="Email Address">
                   <span id="emailError" class="error-msg"></span>
               </div>

               <div class="form-group">
                   <input type="tel" id="contact" name="contact" placeholder="Contact Number">
                   <span id="contactError" class="error-msg"></span>
               </div>

               <div class="form-group">
                   <input type="text" id="address" name="address" placeholder="Address">
                   <span id="addressError" class="error-msg"></span>
               </div>

               <div class="form-group">
                   <input type="password" id="password" name="password" placeholder="Create Password">
                   <span id="passwordError" class="error-msg"></span>
               </div>

               <button type="submit" class="btn-login">Create Account</button>

               <p id="serverSideError" style="color:red;">
                   <%= request.getParameter("error") != null ? request.getParameter("error") : "" %>
               </p>
           </form>
            <p style="margin-top: 20px; color: #666;">
                Already have one? <a href="login.jsp" style="color: #0070ba; text-decoration: none;">Log In</a>
            </p>
        </div>
    </div>

    <script>
    function validateForm(event) {

        const serverErr = document.getElementById("serverSideError");
        if (serverErr) serverErr.innerText = "";


        const nameError = document.getElementById("nameError");
        nameError.innerText = "";

        const name = document.getElementById("name").value.trim();

        if (name === "") {
            nameError.innerText = "Full name is required.";

            event.preventDefault();
            return false;
        }
        return true;
    }
    function validateForm(event) {
        const passwordInput = document.getElementById("password");
        const passwordError = document.getElementById("passwordError");
        const passwordValue = passwordInput.value;


        passwordError.innerText = "";

        if (passwordValue.length < 8) {
            passwordError.innerText = "Password must be at least 8 digits.";
            event.preventDefault();
            return false;
        }
        return true;
    }
    </script>
</body>
</html>