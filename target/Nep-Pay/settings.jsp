<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/15/2026
  Time: 6:17 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DigiPay | Settings</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-blue: #0070ba;
            --bg-gray: #f5f7fa;
            --text-dark: #2c2e2f;
            --text-light: #6c7378;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        .nav-links {
            display: flex;
            align-items: center;
        }
        body {
            background-color: var(--bg-gray);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--text-dark);
        }
        .settings-container {
            display: flex;
            max-width: 1100px;
            margin: 40px auto;
            gap: 30px;
            padding: 0 20px;
        }
        .settings-sidebar {
            width: 250px;
            background: var(--white);
            border-radius: 16px;
            padding: 20px;
            box-shadow: var(--shadow);
            height: fit-content;
        }
        .sidebar-item {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            margin-bottom: 8px;
            border-radius: 10px;
            cursor: pointer;
            color: var(--text-light);
            font-weight: 500;
            transition: all 0.3s;
        }

        .settings-link {
            transition: transform 0.3s ease, color 0.3s ease;
        }
        .sidebar-item.active {
            background-color: #eaf4ff;
            color: var(--primary-blue);
        }
        .settings-main {
            flex: 1;
            background: var(--white);
            border-radius: 16px;
            padding: 35px;
            box-shadow: var(--shadow);
        }
        .settings-section-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 30px;
            border-bottom: 1px solid #eee;
            padding-bottom: 15px;
        }
        .setting-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid #f9f9f9;
        }
        .setting-info h4 {
            margin: 0 0 5px 0;
            font-size: 16px;
        }

        .setting-info p {
            margin: 0;
            color: var(--text-light);
            font-size: 13px;
        }


        .switch {
            position: relative;
            display: inline-block;
            width: 46px;
            height: 24px;
        }

        .switch input { opacity: 0; width: 0; height: 0; }

        .slider {
            position: absolute;
            cursor: pointer;
            top: 0; left: 0; right: 0; bottom: 0;
            background-color: #ccc;
            transition: .4s;
            border-radius: 24px;
        }

        input:checked + .slider { background-color: var(--primary-blue); }

        .slider:before {
            position: absolute;
            content: "";
            height: 18px; width: 18px;
            left: 3px; bottom: 3px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }

        .settings-content {
            display: none;
            animation: fadeIn 0.3s ease-in-out;
        }


        .settings-content.active {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .add-btn {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            border: 2px dashed #ddd;
            background: transparent;
            border-radius: 12px;
            color: #666;
            cursor: pointer;
            font-weight: 600;
        }
        .back-home-link {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            color: #0070ba; /* DigiPay Blue */
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            border-radius: 10px;
            transition: background 0.3s;
        }

        .back-home-link .arrow {
            margin-right: 10px;
            font-size: 18px;
            transition: transform 0.3s;
        }

        .back-home-link:hover {
            background-color: #f0f7ff;
        }

        .back-home-link:hover .arrow {
            transform: translateX(-5px);
        }

        input:checked + .slider:before { transform: translateX(22px); }

    </style>
</head>
<body>
     <div class="settings-container">
         <div class="settings-sidebar">
         <a href="home.jsp" class="back-home-link">
                 <span class="arrow">←</span> Back to Home
             </a>
             <hr style="border: 0; border-top: 1px solid #eee; margin: 15px 0;">
             <div class="sidebar-item active">Account Security</div>
             <div class="sidebar-item">Payments & Cards</div>
             <div class="sidebar-item">Notifications</div>
             <div class="sidebar-item">Data & Privacy</div>
         </div>

         <div class="settings-main">
             <div id="security" class="settings-content active">
                 <h2 class="settings-section-title">Security Settings</h2>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Two-Step Verification</h4>
                         <p>Add a layer of security to your account.</p>
                     </div>
                     <label class="switch"><input type="checkbox" checked><span class="slider"></span></label>
                 </div>
                 </div>

             <div id="payments" class="settings-content">
                 <h2 class="settings-section-title">Payments & Cards</h2>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Primary Currency</h4>
                         <p>Set the default currency for your transactions.</p>
                     </div>
                     <select style="padding: 8px; border-radius: 8px; border: 1px solid #ddd;">
                         <option>USD - US Dollar</option>
                         <option>EUR - Euro</option>
                         <option>NPR - Nepalese Rupee</option>
                     </select>
                 </div>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Visa Card •••• 4242</h4>
                         <p>Default Payment Method</p>
                     </div>
                     <span style="color: #ff4d4d; cursor: pointer; font-weight: 600;">Remove</span>
                 </div>
                 <button class="add-btn">+ Add New Card</button>
             </div>

             <div id="notifications" class="settings-content">
                 <h2 class="settings-section-title">Notifications</h2>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Email Notifications</h4>
                         <p>Receive receipts and security alerts via email.</p>
                     </div>
                     <label class="switch"><input type="checkbox" checked><span class="slider"></span></label>
                 </div>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Marketing Offers</h4>
                         <p>Get notified about new DigiPay features and promos.</p>
                     </div>
                     <label class="switch"><input type="checkbox"><span class="slider"></span></label>
                 </div>
             </div>

             <div id="privacy" class="settings-content">
                 <h2 class="settings-section-title">Data & Privacy</h2>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Search Visibility</h4>
                         <p>Allow others to find you by your email or phone number.</p>
                     </div>
                     <label class="switch"><input type="checkbox" checked><span class="slider"></span></label>
                 </div>
                 <div class="setting-row">
                     <div class="setting-info">
                         <h4>Personalized Ads</h4>
                         <p>Use your activity to show more relevant offers.</p>
                     </div>
                     <label class="switch"><input type="checkbox"><span class="slider"></span></label>
                 </div>
                 <button style="margin-top:20px; color:red; border:none; background:none; cursor:pointer;">Close Account</button>
             </div>
         </div>
         <script>
             document.querySelectorAll('.sidebar-item').forEach(item => {
                 item.addEventListener('click', function() {

                     document.querySelectorAll('.sidebar-item').forEach(i => i.classList.remove('active'));

                     this.classList.add('active');


                     document.querySelectorAll('.settings-content').forEach(content => content.classList.remove('active'));


                     const targetId = this.innerText.toLowerCase().replace(/ & /g, '').replace(/ /g, '');

                     if(targetId.includes("security")) document.getElementById('security').classList.add('active');
                     if(targetId.includes("payments")) document.getElementById('payments').classList.add('active');
                     if(targetId.includes("notifications")) document.getElementById('notifications').classList.add('active');
                     if(targetId.includes("privacy")) document.getElementById('privacy').classList.add('active');
                 });
             });
         </script>
</body>
</html>