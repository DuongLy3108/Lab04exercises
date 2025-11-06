<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // 1. Retrieve all form parameters
    String studentIdStr = request.getParameter("id");
    String fullName = request.getParameter("fullName");
    String email = request.getParameter("email");
    String major = request.getParameter("major");
    // (We don't need studentCode, as it's readonly and we're not updating it)

    // 2. Server-side validation
    // (Test Case: Empty name)
    if (fullName == null || fullName.trim().isEmpty()) {
        
        // Send error message back to the edit form
        request.setAttribute("errorMessage", "Full name is required.");
        
        // Forward back to the edit form (we need to pass the ID back)
        RequestDispatcher rd = request.getRequestDispatcher("edit_student.jsp?id=" + studentIdStr);
        rd.forward(request, response);
        
        return; // Stop execution
    }

    // 3. Declare JDBC variables
    Connection conn = null;
    PreparedStatement pstmt = null;
    int studentId = 0;

    String jdbcURL = "jdbc:mysql://localhost:3306/student_management";
    String dbUser = "root";
    String dbPass = "your_password"; // <-- !!! REPLACE WITH YOUR PASSWORD

    try {
        // Parse the ID
        studentId = Integer.parseInt(studentIdStr);

        // 4. Connect and Prepare Statement
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

        // 5. Create the UPDATE query
        String sql = "UPDATE students SET full_name = ?, email = ?, major = ? WHERE id = ?";
        pstmt = conn.prepareStatement(sql);
        
        // Set values for the ? placeholders
        pstmt.setString(1, fullName);
        pstmt.setString(2, email);
        pstmt.setString(3, major);
        pstmt.setInt(4, studentId); // This is the WHERE clause

        // 6. Execute the update
        int rowsAffected = pstmt.executeUpdate();

        if (rowsAffected > 0) {
            // 7. SUCCESS: Redirect back to the list page
            response.sendRedirect("list_students.jsp?updateSuccess=true");
        } else {
            // (Test Case: Invalid ID)
            // This happens if the ID doesn't exist (e.g., id=999)
            request.setAttribute("errorMessage", "Student not found, update failed.");
            RequestDispatcher rd = request.getRequestDispatcher("edit_student.jsp?id=" + studentIdStr);
            rd.forward(request, response);
        }

    } catch (NumberFormatException e) {
        // This catches if the id=... parameter is invalid (e.g., "abc")
        request.setAttribute("errorMessage", "Invalid student ID format.");
        RequestDispatcher rd = request.getRequestDispatcher("list_students.jsp"); // Go back to list
        rd.forward(request, response);
        
    } catch (Exception e) {
        // 8. FAILURE: Handle general errors
        request.setAttribute("errorMessage", "Database error: " + e.getMessage());
        RequestDispatcher rd = request.getRequestDispatcher("edit_student.jsp?id=" + studentIdStr);
        rd.forward(request, response);
        
        e.printStackTrace();

    } finally {
        // 9. Always close resources
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
%>