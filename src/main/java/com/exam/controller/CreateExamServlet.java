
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

@WebServlet("/CreateExamServlet")
public class CreateExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String examName = request.getParameter("examName");
        String subject = request.getParameter("subject");
        String duration = request.getParameter("duration");
        String totalMarks = request.getParameter("totalMarks");

        if (examName == null || examName.trim().isEmpty()
                || subject == null || subject.trim().isEmpty()
                || duration == null || totalMarks == null) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Please fill all exam details.");
            return;
        }

        try {
            int durationValue = Integer.parseInt(duration);
            int marksValue = Integer.parseInt(totalMarks);

            if (durationValue <= 0 || marksValue <= 0) {
                throw new NumberFormatException();
            }

            Map<String, String> exam = new HashMap<>();
            exam.put("examName", examName.trim());
            exam.put("subject", subject.trim());
            exam.put("duration", duration);
            exam.put("totalMarks", totalMarks);

            List<Map<String, String>> exams =
                    (List<Map<String, String>>) getServletContext()
                            .getAttribute("exams");

            if (exams == null) {
                exams = new ArrayList<>();
                getServletContext().setAttribute("exams", exams);
            }

            synchronized (exams) {
                exams.add(exam);
            }

            response.sendRedirect("exam-list.jsp");

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Duration and total marks must be positive numbers.");
        }
    }
}


