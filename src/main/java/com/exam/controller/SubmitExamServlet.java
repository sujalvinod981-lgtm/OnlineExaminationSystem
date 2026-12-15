
package com.exam.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SubmitExamServlet")
public class SubmitExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String[] correctAnswers = {"A", "B", "C", "C", "B"};

        int score = 0;

        for (int i = 0; i < correctAnswers.length; i++) {

            String answer = request.getParameter("q" + (i + 1));

            if (correctAnswers[i].equals(answer)) {
                score++;
            }
        }

        request.setAttribute("score", score);
        request.setAttribute("total", correctAnswers.length);
        request.setAttribute("percentage",
                (score * 100) / correctAnswers.length);

        request.getRequestDispatcher("result.jsp")
               .forward(request, response);
    }
}
