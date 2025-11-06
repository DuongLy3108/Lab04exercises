<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // 1. Retrieve form parameters
    String studentCode = request.getParameter("studentCode");
    String fullName = request.getParameter("fullName");
    String email = request.getParameter("email");
    String major = request.getParameter("major");

    // 2. Server-side validation
    if (studentCode == null || studentCode.trim().isEmpty() || fullName == null || fullName.trim().isEmpty()) {
        
        // Send an error message back to the add_student.jsp page
        request.setAttribute("errorMessage", "Student code and full name are required.");
        
        // Forward back to the form page
        RequestDispatcher rd = request.getRequestDispatcher("add_student.jsp");
        rd.forward(request, response);
        
        return; // Stop execution
    }

    // 3. Declare JDBC variables
    Connection conn = null;
    PreparedStatement pstmt = null;

    String jdbcURL = "jdbc:mysql://localhost:3306/student_management";
    String dbUser = "root";
    String dbPass = "Duongmap31082003"; // <-- !!! REPLACE WITH YOUR PASSWORD

    try {
        // 4. Connect and prepare the statement
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

        // Use PreparedStatement to prevent SQL injection
        String sql = "INSERT INTO students (student_code, full_name, email, major) VALUES (?, ?, ?, ?)";
        pstmt = conn.prepareStatement(sql);
        
        // Set values for the ? placeholders
        pstmt.setString(1, studentCode);
        pstmt.setString(2, fullName);
        pstmt.setString(3, email);
        pstmt.setString(4, major);

        // 5. Execute the INSERT statement
        pstmt.executeUpdate();

        // 6. SUCCESS: Redirect back to the student list
        response.sendRedirect("list_students.jsp?addSuccess=true");

    } catch (SQLException e) {
        // 7. FAILURE: Handle errors
        String errorMessage = "Database error: " + e.getMessage();
        
        // Check for duplicate student code error (MySQL error code 1062)
        if (e.getErrorCode() == 1062) {
            errorMessage = "Student code '" + studentCode + "' already exists.";
        }
        
        // Send error message and forward back to the form
        request.setAttribute("errorMessage", errorMessage);
        RequestDispatcher rd = request.getRequestDispatcher("add_student.jsp");
        rd.forward(request, response);
        
        e.printStackTrace();
        
    } catch (Exception e) {
        // Handle other general errors
        request.setAttribute("errorMessage", "Error: " + e.getMessage());
        RequestDispatcher rd = request.getRequestDispatcher("add_student.jsp");
        rd.forward(request, response);
        
        e.printStackTrace();

    } finally {
        // 8. Always close resources
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
%>
