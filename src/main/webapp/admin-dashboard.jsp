
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Online Examination System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #f4f7fc;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background-color: #172554;
        }

        .navbar-brand {
            color: white;
            font-weight: bold;
        }

        .dashboard-container {
            padding: 40px 20px;
        }

        .dashboard-card {
            background: white;
            border: none;
            border-radius: 12px;
            padding: 30px;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.2s;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
        }

        .dashboard-card h4 {
            color: #172554;
            font-weight: bold;
        }

        .dashboard-card p {
            color: #64748b;
        }

        .btn-dashboard {
            background-color: #172554;
            color: white;
            border: none;
        }

        .btn-dashboard:hover {
            background-color: #2563eb;
            color: white;
        }

        footer {
            margin-top: 60px;
            padding: 15px;
            text-align: center;
            color: #64748b;
        }
    </style>
</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="admin-dashboard.jsp">
            Online Examination System
        </a>

        <div class="ms-auto">
            <span class="text-white me-3">Admin Panel</span>
            <a href="index.jsp" class="btn btn-outline-light btn-sm">
                Logout
            </a>
        </div>
    </div>
</nav>

<!-- Dashboard -->
<div class="container dashboard-container">

    <div class="text-center mb-5">
        <h2 class="fw-bold">Admin Dashboard</h2>
        <p class="text-muted">
            Manage examinations, questions and student results.
        </p>
    </div>

    <div class="row g-4">

        <!-- Create Exam -->
        <div class="col-md-4">
            <div class="dashboard-card text-center">
                <h4>Manage Exams</h4>
                <p>Create and manage examinations.</p>
                <a href="create-exam.jsp" class="btn btn-dashboard">
                    Create Exam
                </a>
            </div>
        </div>

        <!-- Manage Questions -->
        <div class="col-md-4">
            <div class="dashboard-card text-center">
                <h4>Manage Questions</h4>
                <p>Add multiple-choice questions to examinations.</p>
                <a href="add-question.jsp" class="btn btn-dashboard">
                    Add Questions
                </a>
            </div>
        </div>

        <!-- View Results -->
        <div class="col-md-4">
            <div class="dashboard-card text-center">
                <h4>View Results</h4>
                <p>View examination results of students.</p>
                <a href="result.jsp" class="btn btn-dashboard">
                    View Results
                </a>
            </div>
        </div>

    </div>

</div>

<footer>
    Online Examination System | Admin Dashboard
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
