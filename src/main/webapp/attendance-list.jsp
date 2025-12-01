<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.attendance.StudentAttendanceRecord" %>

<!DOCTYPE html>
<html>
<head>
    <title>Attendance Records</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f5f9;
            margin: 0;
            padding: 30px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .container {
            max-width: 900px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #667eea;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background: #f3f6ff;
        }

        .present {
            color: green;
            font-weight: bold;
        }

        .absent {
            color: red;
            font-weight: bold;
        }

        .back-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 18px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .back-btn:hover {
            background: #5563c1;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Attendance Records</h2>

    <%
        List<StudentAttendanceRecord> attendanceList =
            (List<StudentAttendanceRecord>) request.getAttribute("attendanceList");

        if (attendanceList == null || attendanceList.isEmpty()) {
    %>
        <p style="text-align:center;">No attendance records found.</p>
    <%
        } else {
    %>
        <table>
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Date</th>
                <th>Status</th>
            </tr>

    <%
            for (StudentAttendanceRecord record : attendanceList) {
                String cssClass =
                    "Present".equals(record.getStatus()) ? "present" : "absent";
    %>
            <tr>
                <td><%= record.getStudentId() %></td>
                <td><%= record.getStudentName() %></td>
                <td><%= record.getDate() %></td>
                <td class="<%= cssClass %>"><%= record.getStatus() %></td>
            </tr>
    <%
            }
        }
    %>
        </table>

    <a href="index.jsp" class="back-btn">➜ Add New Attendance</a>

</div>

</body>
</html>
