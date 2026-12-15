
package com.exam.controller;

import java.io.IOException;

import com.exam.util.StudentStore;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        response.setContentType("text/html;charset=UTF-8");

        if (!StudentStore.login(email, password)) {
            response.getWriter().println("<h3>Invalid email or password!</h3>");
            response.getWriter().println(
                "<a href='student-login.jsp'>Try Again</a>");
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("studentEmail", email.trim().toLowerCase());

        response.sendRedirect("student-dashboard.jsp");
    }
}

