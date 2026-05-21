package com.digipay.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

@WebServlet("/ProfileUploadServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class ProfileUploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String updatedEmail = request.getParameter("email");

            if (updatedEmail != null && !updatedEmail.trim().isEmpty()) {

                request.getSession().setAttribute("user_email", updatedEmail.trim());

            }

            String applicationPath = request.getServletContext().getRealPath("");
            String uploadPath = applicationPath + File.separator + "resources" + File.separator + "Images";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            Part filePart = request.getPart("profilePic");

            if (filePart != null && filePart.getSize() > 0) {
                String fileName = "user-profile.png";
                String filePath = uploadPath + File.separator + fileName;

                filePart.write(filePath);

                request.getSession().setAttribute("user_profile_pic", "resources/Images/" + fileName);
            }

            response.sendRedirect(request.getContextPath() + "/home.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("File upload or text update failed: " + e.getMessage());
        }
    }
}