
package com.exam.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String examId = request.getParameter("examId");
        String question = request.getParameter("question");
        String optionA = request.getParameter("optionA");
        String optionB = request.getParameter("optionB");
        String optionC = request.getParameter("optionC");
        String optionD = request.getParameter("optionD");
        String correctAnswer = request.getParameter("correctAnswer");

        if (examId == null || question == null || question.trim().isEmpty()
                || optionA == null || optionB == null
                || optionC == null || optionD == null
                || correctAnswer == null) {

            response.sendError(400, "Please fill all question details.");
            return;
        }

        try {
            int id = Integer.parseInt(examId);

            if (id <= 0 || !correctAnswer.matches("[A-D]")) {
                throw new NumberFormatException();
            }

            Map<String, String> questionData = new HashMap<>();
            questionData.put("question", question.trim());
            questionData.put("optionA", optionA.trim());
            questionData.put("optionB", optionB.trim());
            questionData.put("optionC", optionC.trim());
            questionData.put("optionD", optionD.trim());
            questionData.put("correctAnswer", correctAnswer);

            Map<Integer, List<Map<String, String>>> allQuestions =
                    (Map<Integer, List<Map<String, String>>>) getServletContext()
                            .getAttribute("questions");

            if (allQuestions == null) {
                allQuestions = new HashMap<>();
                getServletContext().setAttribute("questions", allQuestions);
            }

            synchronized (allQuestions) {
                allQuestions.computeIfAbsent(id, k -> new ArrayList<>())
                            .add(questionData);
            }

            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println("<h2>Question added successfully!</h2>");
            response.getWriter().println("<a href='add-question.jsp'>Add another question</a>");

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid exam ID or correct answer.");
        }
    }
}
