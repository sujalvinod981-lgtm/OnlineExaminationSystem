
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: Arial, sans-serif;
        }

        .login-container {
            max-width: 420px;
            margin: 90px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .btn-login {
            background: #172554;
            color: white;
        }

        .btn-login:hover {
            background: #2563eb;
            color: white;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="login-container">

        <h2 class="text-center fw-bold mb-2">Student Login</h2>
        <p class="text-center text-muted mb-4">
            Login to access your examinations
        </p>

        <form action="StudentLoginServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email"
                       class="form-control"
                       placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password"
                       class="form-control"
                       placeholder="Enter your password" required>
            </div>

            <button type="submit" class="btn btn-login w-100">
                Login
            </button>

        </form>

        <p class="text-center mt-3 mb-0">
            <a href="index.jsp">Back to Home</a>
        </p>

    </div>
</div>
<p class="text-center mt-3">
    New student?
    <a href="student-register.jsp">Create an account</a>
</p>
</body>
</html>

