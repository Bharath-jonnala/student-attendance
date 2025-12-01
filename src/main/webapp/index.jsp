<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Attendance</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card {
            background: white;
            padding: 30px;
            width: 380px;
            border-radius: 12px;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 12px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        input:focus, select:focus {
            border-color: #667eea;
            outline: none;
        }

        .btn {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background: #667eea;
            color: white;
            border: none;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
        }

        .btn:hover {
            background: #5563c1;
        }

        .status-msg {
            font-size: 13px;
            margin-top: 5px;
        }
    </style>

    <script>
        function validateForm() {
            let id = document.getElementById("studentId").value;
            let name = document.getElementById("studentName").value;

            if (id.length < 3) {
                alert("Student ID must be at least 3 characters");
                return false;
            }

            if (name.length < 3) {
                alert("Student Name must be at least 3 characters");
                return false;
            }

            return true;
        }

        function showStatus() {
            let status = document.getElementById("status").value;
            document.getElementById("statusMsg").innerHTML =
                "Selected Status: " + status;
        }
    </script>
</head>
<body>

<div class="card">
    <h2>Student Attendance</h2>

    <form action="submitAttendance" method="post" onsubmit="return validateForm()">

        <label>Student ID</label>
        <input type="text" id="studentId" name="studentId" required>

        <label>Student Name</label>
        <input type="text" id="studentName" name="studentName" required>

        <label>Date</label>
        <input type="date" name="date" required>

        <label>Status</label>
        <select name="status" id="status" onchange="showStatus()">
            <option value="Present">Present</option>
            <option value="Absent">Absent</option>
        </select>

        <div class="status-msg" id="statusMsg"></div>

        <button type="submit" class="btn">Submit Attendance</button>
    </form>
</div>

</body>
</html>
