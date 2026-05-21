package com.digipay.servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/UpdatePasswordServlet")
public class UpdatePasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String newPass = request.getParameter("newPassword");

        if (newPass != null && !newPass.isEmpty()) {

            HttpSession session = request.getSession();
            session.setAttribute("user_password", newPass);


            response.sendRedirect("settings.jsp?update=success");
        } else {
            response.sendRedirect("settings.jsp?update=error");
        }
    }
}