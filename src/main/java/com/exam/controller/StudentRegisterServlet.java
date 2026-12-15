
package com.exam.controller;

import java.io.IOException;

import com.exam.util.StudentStore;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (name == null || name.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || confirmPassword == null
                || password.isEmpty() || confirmPassword.isEmpty()) {

            response.getWriter().println("Please fill all fields.");
            return;
        }

        if (password.length() < 8) {
            response.getWriter().println(
                "Password must be at least 8 characters.");
            return;
        }

        if (!password.equals(confirmPassword)) {
            response.getWriter().println("Passwords do not match.");
            return;
        }

        boolean registered = StudentStore.register(
                name.trim(), email.trim(), password);

        if (!registered) {
            response.getWriter().println(
                "<h3>Email is already registered!</h3>");
            response.getWriter().println(
                "<a href='student-register.jsp'>Try Again</a>");
            return;
        }

        response.getWriter().println(
            "<h2>Student Registration Successful!</h2>");
        response.getWriter().println(
            "<p>Your account has been created.</p>");
        response.getWriter().println(
            "<a href='student-login.jsp'>Go to Student Login</a>");
    }
}
