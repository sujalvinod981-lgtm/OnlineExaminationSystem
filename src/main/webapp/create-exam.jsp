<!DOCTYPE html>
<html>
<head>
    <title>Create Exam</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-body p-4">

            <h2 class="mb-4">Create New Exam</h2>

            <form action="CreateExamServlet" method="post">

                <div class="mb-3">
                    <label class="form-label">Exam Name</label>
                    <input type="text" name="examName" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Subject</label>
                    <input type="text" name="subject" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Duration (Minutes)</label>
                    <input type="number" name="duration" class="form-control" min="1" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Total Marks</label>
                    <input type="number" name="totalMarks" class="form-control" min="1" required>
                </div>

                <button type="submit" class="btn btn-primary">Create Exam</button>
                <a href="admin-dashboard.jsp" class="btn btn-secondary">Back</a>

            </form>

        </div>
    </div>
</div>

</body>
</html>
