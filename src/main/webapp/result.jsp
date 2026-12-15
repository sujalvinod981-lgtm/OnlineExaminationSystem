
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Examination Result</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: Arial, sans-serif;
        }

        .result-card {
            max-width: 550px;
            margin: 80px auto;
            padding: 40px;
            background: white;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .score {
            font-size: 55px;
            font-weight: bold;
            color: #172554;
        }

        .btn-home {
            background: #172554;
            color: white;
        }

        .btn-home:hover {
            background: #2563eb;
            color: white;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="result-card">

        <h2 class="fw-bold mb-3">Examination Result</h2>

        <p class="text-muted">Your examination has been submitted.</p>

        <div class="score">
            <%= request.getAttribute("score") != null
                ? request.getAttribute("score") : "--" %>
            /
            <%= request.getAttribute("total") != null
                ? request.getAttribute("total") : "--" %>
        </div>

        <h5 class="mt-3">Your Score</h5>

        <h4 class="text-primary mt-3">
            <%= request.getAttribute("percentage") != null
                ? request.getAttribute("percentage") + "%" : "--" %>
        </h4>

        <p class="mt-3 text-muted">
            Thank you for attending the examination.
        </p>

        <a href="student-dashboard.jsp" class="btn btn-home mt-3 px-4">
            Back to Dashboard
        </a>

    </div>

</div>

</body>
</html>
