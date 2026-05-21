package com.digipay.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/PaymentRedirectServlet")
public class PaymentRedirectServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null && session.getAttribute("user_name") != null) {

            response.sendRedirect("home.jsp");
        } else {

            response.sendRedirect("login.jsp?msg=Please login or signup to make a payment");
        }
    }
}