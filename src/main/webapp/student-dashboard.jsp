
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #172554;
        }

        .dashboard-card {
            border: none;
            border-radius: 12px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .dashboard-card h4 {
            color: #172554;
            font-weight: bold;
        }

        .btn-primary {
            background: #172554;
            border: none;
        }

        .btn-primary:hover {
            background: #2563eb;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="student-dashboard.jsp">
            Student Portal
        </a>

        <a href="index.jsp" class="btn btn-outline-light btn-sm">
            Logout
        </a>
    </div>
</nav>

<div class="container py-5">

    <div class="mb-4">
        <h2 class="fw-bold">Student Dashboard</h2>
        <p class="text-muted">
            Welcome to your Online Examination System.
        </p>
    </div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="dashboard-card">
                <h4>Available Exams</h4>
                <p>View examinations available for you.</p>
                <a href="exam-list.jsp" class="btn btn-primary">
                    View Exams
                </a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="dashboard-card">
                <h4>My Results</h4>
                <p>Check your examination performance.</p>
                <a href="result.jsp" class="btn btn-primary">
                    View Results
                </a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="dashboard-card">
                <h4>My Profile</h4>
                <p>View your student account details.</p>
                <button class="btn btn-primary" disabled>
                    Coming Soon
                </button>
            </div>
        </div>

    </div>

</div>

</body>
</html>
