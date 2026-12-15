
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Examination System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fc;
        }

        .navbar, footer {
            background: #172554;
        }

        .hero {
            min-height: 65vh;
            display: flex;
            align-items: center;
            background: linear-gradient(120deg, #172554, #2563eb);
            color: white;
        }

        .hero h1 {
            font-size: 45px;
            font-weight: bold;
        }

        .feature-card {
            border: none;
            border-radius: 12px;
            padding: 25px;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        footer {
            color: white;
            padding: 18px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">
            Online Exam System
        </a>

        <div class="ms-auto">
            <a href="student-register.jsp" class="btn btn-outline-light me-2">
                Register
            </a>
            <a href="student-login.jsp" class="btn btn-outline-light me-2">
                Student Login
            </a>
            <a href="admin-login.jsp" class="btn btn-warning">
                Admin Login
            </a>
        </div>
    </div>
</nav>

<section class="hero">
    <div class="container text-center">
        <h1>Welcome to Online Examination System</h1>

        <p class="lead mt-3">
            A simple platform to conduct and manage online examinations.
        </p>

        <a href="student-register.jsp" class="btn btn-warning btn-lg mt-3">
            Get Started
        </a>
    </div>
</section>

<section class="container py-5">
    <h2 class="text-center fw-bold mb-4">Our Features</h2>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h4>Student Portal</h4>
                <p>Register, log in and access available examinations.</p>
                <a href="student-register.jsp" class="btn btn-primary">
                    Student Registration
                </a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h4>Online Examinations</h4>
                <p>Attempt multiple-choice questions online.</p>
                <a href="student-login.jsp" class="btn btn-primary">
                    Student Login
                </a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h4>Admin Management</h4>
                <p>Create examinations and manage questions.</p>
                <a href="admin-login.jsp" class="btn btn-primary">
                    Admin Login
                </a>
            </div>
        </div>

    </div>
</section>

<footer class="text-center">
    <p class="mb-0">
        © 2026 Online Examination System | All Rights Reserved
    </p>
</footer>

</body>
</html>
