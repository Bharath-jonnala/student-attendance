package com.example.attendance;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/submitAttendance")
public class StudentAttendanceServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentId = request.getParameter("studentId");
        String studentName = request.getParameter("studentName");
        String date = request.getParameter("date");
        String status = request.getParameter("status");

        // Get list from application context (shared for all users)
        List<StudentAttendanceRecord> attendanceList =
                (List<StudentAttendanceRecord>) getServletContext().getAttribute("attendanceList");

        if (attendanceList == null) {
            attendanceList = new ArrayList<>();
        }

        // Add new record
        StudentAttendanceRecord record =
                new StudentAttendanceRecord(studentId, studentName, date, status);
        attendanceList.add(record);

        // Store back in context
        getServletContext().setAttribute("attendanceList", attendanceList);

        // Forward to JSP to display list
        request.setAttribute("attendanceList", attendanceList);
        request.getRequestDispatcher("attendance-list.jsp").forward(request, response);
    }
}
