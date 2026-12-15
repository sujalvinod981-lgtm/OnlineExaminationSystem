
<%@ page import="java.util.List, java.util.Map" %>
<%
    List<Map<String, String>> exams =
        (List<Map<String, String>>) application.getAttribute("exams");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Questions</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-body p-4">

            <h2 class="mb-4">Add Exam Questions</h2>

            <% if (exams == null || exams.isEmpty()) { %>
                <div class="alert alert-warning">
                    No exams available. Please create an exam first.
                </div>
                <a href="create-exam.jsp" class="btn btn-primary">
                    Create Exam
                </a>
            <% } else { %>

                <form action="AddQuestionServlet" method="post">

                    <div class="mb-3">
                        <label class="form-label">Select Exam</label>
                        <select name="examId" class="form-select" required>
                            <option value="">Choose Exam</option>
                            <% for (int i = 0; i < exams.size(); i++) { %>
                                <option value="<%= i + 1 %>">
                                    <%= exams.get(i).get("examName") %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Question</label>
                        <textarea name="question" class="form-control"
                                  rows="3" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Option A</label>
                        <input type="text" name="optionA"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Option B</label>
                        <input type="text" name="optionB"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Option C</label>
                        <input type="text" name="optionC"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Option D</label>
                        <input type="text" name="optionD"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Correct Answer</label>
                        <select name="correctAnswer" class="form-select" required>
                            <option value="">Select Correct Answer</option>
                            <option value="A">Option A</option>
                            <option value="B">Option B</option>
                            <option value="C">Option C</option>
                            <option value="D">Option D</option>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-primary">
                        Add Question
                    </button>

                    <a href="admin-dashboard.jsp"
                       class="btn btn-secondary">Back</a>

                </form>

            <% } %>

        </div>
    </div>
</div>

</body>
</html>

