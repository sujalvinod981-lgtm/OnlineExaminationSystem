
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: Arial, sans-serif;
        }

        .register-box {
            max-width: 500px;
            margin: 50px auto;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .btn-register {
            background: #172554;
            color: white;
        }

        .btn-register:hover {
            background: #2563eb;
            color: white;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="register-box">

        <h2 class="text-center fw-bold">Student Registration</h2>
        <p class="text-center text-muted mb-4">
            Create your student account
        </p>

        <form action="StudentRegisterServlet" method="post">

            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control"
                       placeholder="Enter full name" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control"
                       placeholder="Enter email address" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Create password" minlength="8" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Confirm Password</label>
                <input type="password" name="confirmPassword"
                       class="form-control"
                       placeholder="Confirm password" minlength="8" required>
            </div>

            <button type="submit" class="btn btn-register w-100">
                Create Account
            </button>

        </form>

        <p class="text-center mt-3">
            Already registered?
            <a href="student-login.jsp">Login here</a>
        </p>

        <p class="text-center">
            <a href="index.jsp">Back to Home</a>
        </p>

    </div>
</div>

</body>
</html>
