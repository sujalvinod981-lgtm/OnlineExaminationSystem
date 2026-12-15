
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Examination</title>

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

        .navbar-brand {
            color: white;
            font-weight: bold;
        }

        .exam-container {
            max-width: 850px;
            margin: 40px auto;
        }

        .question-card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.07);
        }

        .question-title {
            color: #172554;
            font-weight: bold;
        }

        .btn-submit {
            background: #172554;
            color: white;
        }

        .btn-submit:hover {
            background: #2563eb;
            color: white;
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="container">
        <a class="navbar-brand" href="student-dashboard.jsp">
            Online Examination System
        </a>
        <span class="text-white">Java Programming Exam</span>
    </div>
</nav>

<div class="container exam-container">

    <div class="text-center mb-4">
        <h2 class="fw-bold">Java Programming Examination</h2>
        <p class="text-muted">Answer all questions and submit your examination.</p>
        <span class="badge bg-primary">Total Questions: 5</span>
    </div>

    <form action="SubmitExamServlet" method="post">

        <!-- Question 1 -->
        <div class="question-card">
            <h5 class="question-title">1. What is Java?</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q1" value="A" required>
                <label class="form-check-label">Programming Language</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q1" value="B">
                <label class="form-check-label">Operating System</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q1" value="C">
                <label class="form-check-label">Database</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q1" value="D">
                <label class="form-check-label">Web Browser</label>
            </div>
        </div>

        <!-- Question 2 -->
        <div class="question-card">
            <h5 class="question-title">2. Which keyword is used to create a class in Java?</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q2" value="A" required>
                <label class="form-check-label">function</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q2" value="B">
                <label class="form-check-label">class</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q2" value="C">
                <label class="form-check-label">define</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q2" value="D">
                <label class="form-check-label">object</label>
            </div>
        </div>

        <!-- Question 3 -->
        <div class="question-card">
            <h5 class="question-title">3. Which method is the entry point of a Java program?</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q3" value="A" required>
                <label class="form-check-label">start()</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q3" value="B">
                <label class="form-check-label">run()</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q3" value="C">
                <label class="form-check-label">main()</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q3" value="D">
                <label class="form-check-label">execute()</label>
            </div>
        </div>

        <!-- Question 4 -->
        <div class="question-card">
            <h5 class="question-title">4. Which data type stores true or false values?</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q4" value="A" required>
                <label class="form-check-label">int</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q4" value="B">
                <label class="form-check-label">String</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q4" value="C">
                <label class="form-check-label">boolean</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q4" value="D">
                <label class="form-check-label">double</label>
            </div>
        </div>

        <!-- Question 5 -->
        <div class="question-card">
            <h5 class="question-title">5. Which symbol is used to end a Java statement?</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q5" value="A" required>
                <label class="form-check-label">:</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q5" value="B">
                <label class="form-check-label">;</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q5" value="C">
                <label class="form-check-label">,</label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio"
                       name="q5" value="D">
                <label class="form-check-label">.</label>
            </div>
        </div>

        <div class="text-center mb-5">
            <button type="submit" class="btn btn-submit btn-lg px-5">
                Submit Examination
            </button>
        </div>

    </form>

</div>

</body>
</html>
