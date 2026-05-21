<%--
  Created by IntelliJ IDEA.
  User: Dell
  Date: 5/13/2026
  Time: 11:13 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DigiPay | Account Settings</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { font-family: Arial, sans-serif; background-color: #f5f7fa; margin: 0; }
        .settings-container { max-width: 600px; margin: 50px auto; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); text-align: center; }

        .profile-upload-area { position: relative; width: 150px; height: 150px; margin: 0 auto 30px; }
        #profilePreview { width: 150px; height: 150px; border-radius: 50%; object-fit: cover; border: 4px solid #0070ba; }

        .file-input-label {
            position: absolute; bottom: 0; right: 0;
            background: #0070ba; color: white; width: 40px; height: 40px;
            border-radius: 50%; display: flex; justify-content: center; align-items: center;
            cursor: pointer; border: 3px solid white;
        }
        #fileInput { display: none; }

        .user-info-fields { text-align: left; margin-top: 20px; }
        .field { margin-bottom: 20px; }
        label { display: block; font-weight: bold; color: #112b77; margin-bottom: 5px; }
        input[type="text"] { width: 100%; padding: 12px; border: 1px solid #cbd2d6; border-radius: 8px; }

        .btn-save { background: #0070ba; color: white; border: none; padding: 15px 30px; border-radius: 25px; font-weight: bold; cursor: pointer; width: 100%; font-size: 16px; }
        .back-link { display: block; margin-top: 20px; color: #0070ba; text-decoration: none; }
        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            color: #003087;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 15px;
            background-color: #f8f9fa;
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: #0070ba;
            outline: none;
            background-color: #ffffff;
        }
    </style>
</head>
<body>

    <div class="settings-container">
    <div class="settings-container" style="position: relative;">
        <a href="home.jsp" style="position: absolute; left: 20px; top: 20px; color: #0070ba; font-size: 20px; text-decoration: none;">
            <i class="fas fa-home"></i>
        </a>
        <h1>Account Profile</h1>
        </div>
        <form action="${pageContext.request.contextPath}/ProfileUploadServlet" method="POST" enctype="multipart/form-data">
            <div class="profile-upload-area">
                <%
                    String currentPic = (String) session.getAttribute("user_profile_pic");
                    if (currentPic == null) {
                        currentPic = "resources/Images/default-avatar.png";
                    }
                %>
             <img src="<%= currentPic %>" id="profilePreview">
                <label for="fileInput" class="file-input-label">
                    <i class="fas fa-camera"></i>
                </label>
                <input type="file" id="fileInput" name="profilePic" accept="image/*" onchange="previewImage(event)">
            </div>

            <div class="user-info-fields">
                <div class="field">
                    <label>Full Name</label>
                    <input type="text" id="fullName" placeholder="Enter full name">
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" id="emailInput" name="email" value="<%= session.getAttribute("user_email") != null ? session.getAttribute("user_email") : "alice@example.com" %>" />
                </div>

                <div style="display: flex; gap: 20px;">
                    <div class="field" style="flex: 1;">
                        <label>Date of Birth</label>
                        <input type="date" id="dob">
                    </div>
                    <div class="field" style="flex: 1;">
                        <label>Gender</label>
                        <select id="gender" style="width: 100%; padding: 12px; border: 1px solid #cbd2d6; border-radius: 8px;">
                            <option value="">Select</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label>Mobile Number</label>
                    <input type="tel" id="mobileNumber" placeholder="+977-XXXXXXXXXX">
                </div>

                <div style="display: flex; gap: 20px;">
                    <div class="field" style="flex: 1;">
                        <label>Citizen Card ID No.</label>
                        <input type="text" id="citizenId" placeholder="ID Number">
                    </div>
                    <div class="field" style="flex: 1;">
                        <label>Tax Identification Number (TIN)</label>
                        <input type="text" id="taxId" placeholder="TIN/PAN">
                    </div>
                </div>

                <div class="field">
                    <label>Nationality</label>
                    <input type="text" id="nationality" placeholder="e.g. Nepali">
                </div>

                <div class="field">
                    <label>Residential Address</label>
                    <input type="text" id="address" placeholder="Street, City, District">
                </div>
            </div>

            <button type="button" class="btn-save" onclick="validateAndSave()">Update Profile Information</button>

        <script>

            window.addEventListener('load', function() {
                console.log("Initializing Profile Data...");


                const savedImage = localStorage.getItem('userProfilePic');
                if (savedImage) {
                    const profilePreview = document.getElementById('profilePreview');
                    if (profilePreview) {
                        profilePreview.src = savedImage;
                    }
                }


                const savedData = JSON.parse(localStorage.getItem('userProfileData'));
                if (savedData) {
                    if(document.getElementById('fullName')) document.getElementById('fullName').value = savedData.fullName || "";
                    if(document.getElementById('dob')) document.getElementById('dob').value = savedData.dob || "";
                    if(document.getElementById('gender')) document.getElementById('gender').value = savedData.gender || "";
                    if(document.getElementById('mobileNumber')) document.getElementById('mobileNumber').value = savedData.mobile || "";
                    if(document.getElementById('citizenId')) document.getElementById('citizenId').value = savedData.citizenId || "";
                    if(document.getElementById('taxId')) document.getElementById('taxId').value = savedData.taxId || "";
                    if(document.getElementById('nationality')) document.getElementById('nationality').value = savedData.nationality || "";
                    if(document.getElementById('address')) document.getElementById('address').value = savedData.address || "";
                }
            });

            function previewImage(event) {
                const file = event.target.files[0];
                if (!file) return;

                const reader = new FileReader();
                reader.onload = function() {
                    const output = document.getElementById('profilePreview');
                    const imageData = reader.result;


                    output.src = imageData;

                    localStorage.setItem('userProfilePic', imageData);
                    console.log("Image saved successfully.");
                };
                reader.readAsDataURL(file);
            }

            function saveDataToLocal() {
                const profileData = {
                    fullName: document.getElementById('fullName').value,
                    dob: document.getElementById('dob').value,
                    gender: document.getElementById('gender').value,
                    mobile: document.getElementById('mobileNumber').value,
                    citizenId: document.getElementById('citizenId').value,
                    taxId: document.getElementById('taxId').value,
                    nationality: document.getElementById('nationality').value,
                    address: document.getElementById('address').value
                };

                localStorage.setItem('userProfileData', JSON.stringify(profileData));
                console.log("Text data saved successfully.");
            }

            function validateAndSave() {

                saveDataToLocal();
                alert("Success! Your profile information has been updated.");
                location.reload();
            }
        </script>
</body>
</html>