<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%-- Phase 1: Fetch Data --%>
<%
    // 1. Get student ID from URL parameter
    String studentIdStr = request.getParameter("id");

    // Declare variables to pre-fill the form
    String studentCode = "";
    String fullName = "";
    String email = "";
    String major = "";
    
    String errorMessage = null;
    boolean studentFound = false;

    // JDBC variables
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    String jdbcURL = "jdbc:mysql://localhost:3306/student_management";
    String dbUser = "root";
    String dbPass = "your_password"; // <-- !!! REPLACE WITH YOUR PASSWORD

    try {
        if (studentIdStr == null || studentIdStr.trim().isEmpty()) {
            errorMessage = "No student ID provided.";
        } else {
            int studentId = Integer.parseInt(studentIdStr); // Can throw NumberFormatException
            
            // 2. Connect and Query database
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);
            
            String sql = "SELECT * FROM students WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, studentId);
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Student was found
                studentFound = true;
                studentCode = rs.getString("student_code");
                fullName = rs.getString("full_name");
                email = rs.getString("email");
                major = rs.getString("major");
            } else {
                // 5. Handle non-existent ID
                errorMessage = "Student not found with ID: " + studentId;
            }
        }
    } catch (NumberFormatException e) {
        errorMessage = "Invalid student ID format.";
    } catch (Exception e) {
        errorMessage = "Database error: " + e.getMessage();
        e.printStackTrace();
    } finally {
        // Close resources
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
%>

<%-- Phase 2: Display --%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student</title>
    <%-- (You can copy the CSS from add_student.jsp here) --%>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        form { border: 1px solid #ccc; padding: 20px; border-radius: 8px; max-width: 500px; }
        p { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"] { width: 95%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        input[readonly] { background-color: #eee; }
        button { padding: 10px 15px; background-color: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
        a { text-decoration: none; margin-left: 10px; padding: 10px 15px; background-color: #f0f0f0; border: 1px solid #ccc; color: black; border-radius: 4px; }
    </style>
</head>
<body>

    <h2>Edit Student</h2>

    <%-- Display error if one occurred --%>
    <% if (errorMessage != null) { %>
    
        <p style="color:red; font-weight:bold;"><%= errorMessage %></p>
        <a href="list_students.jsp">Back to List</a>
        
    <% } else if (studentFound) { %>

        <%-- Only show the form if the student was found --%>
        <form action="process_edit.jsp" method="POST">
            
            <%-- 6. Include hidden input for student ID --%>
            <input type="hidden" name="id" value="<%= studentIdStr %>">
            
            <p>
                <label for="studentCode">Student Code:</label>
                <%-- 4. Student code field is readonly --%>
                <input type="text" id="studentCode" name="studentCode" value="<%= studentCode %>" readonly>
            </p>
            
            <p>
                <label for="fullName">Full Name:</label>
                <%-- 3. Display form with pre-filled values --%>
                <input type="text" id="fullName" name="fullName" value="<%= fullName %>" required>
            </p>

            <p>
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<%= (email == null ? "" : email) %>">
            </p>

            <p>
                <label for="major">Major:</label>
                <input type="text" id="major" name="major" value="<%= (major == null ? "" : major) %>">
            </p>

            <p>
                <button type="submit">Update Student</button>
                <a href="list_students.jsp">Cancel</a>
            </p>

        </form>
        
    <% } %>

</body>
</html>