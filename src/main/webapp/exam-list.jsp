
<%@ page import="java.util.List, java.util.Map" %>
<%
    List<Map<String, String>> exams =
        (List<Map<String, String>>) application.getAttribute("exams");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Exams</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="student-dashboard.jsp">
            Online Examination System
        </a>
        <a href="student-dashboard.jsp" class="btn btn-light">
            Dashboard
        </a>
    </div>
</nav>

<div class="container mt-5">

    <h2 class="mb-4">Available Examinations</h2>

    <% if (exams == null || exams.isEmpty()) { %>

        <div class="alert alert-info">
            No exams have been created yet.
        </div>

    <% } else { %>

        <div class="row">

            <% for (Map<String, String> exam : exams) { %>

                <div class="col-md-6 mb-4">
                    <div class="card shadow-sm h-100">
                        <div class="card-body">

                            <h4 class="card-title">
                                <%= exam.get("examName") %>
                            </h4>

                            <p>
                                <strong>Subject:</strong>
                                <%= exam.get("subject") %>
                            </p>

                            <p>
                                <strong>Duration:</strong>
                                <%= exam.get("duration") %> minutes
                            </p>

                            <p>
                                <strong>Total Marks:</strong>
                                <%= exam.get("totalMarks") %>
                            </p>

                            <a href="exam.jsp" class="btn btn-primary">
                                Start Exam
                            </a>

                        </div>
                    </div>
                </div>

            <% } %>

        </div>

    <% } %>

</div>

</body>
</html>

