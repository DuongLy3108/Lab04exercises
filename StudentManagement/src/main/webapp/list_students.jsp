<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %> <%-- 1. Import the SQL library --%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>
    <%-- Add some CSS to make the table look nicer --%>
    <style>
        table {
            width: 80%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>

    <h2>Student Management</h2>

    <%-- 2. Declare connection variables --%>
    <%!
        String jdbcURL = "jdbc:mysql://localhost:3306/student_management";
        String dbUser = "root";
        String dbPass = "Duongmap31082003"; // <-- !!! REPLACE WITH YOUR PASSWORD
    %>

    <%-- 3. Declare JDBC variables --%>
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
    %>

    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Student Code</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Major</th>
                <th>Created At</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>

        <%-- 4. Start try-catch-finally block --%>
        <%
            try {
                // Connect to the database (JDBC)
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(jdbcURL, dbUser, dbPass);

                // Create and execute the query
                String sql = "SELECT * FROM students";
                stmt = conn.createStatement();
                rs = stmt.executeQuery(sql);

                // Display data in the HTML table
                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("student_code") %></td>
                        <td><%= rs.getString("full_name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("major") %></td>
                        <td><%= rs.getTimestamp("created_at") %></td>
                    <td>
                        <a href="edit_student.jsp?id=<%= rs.getInt("id") %>">Edit</a>
                    </td>
                    </tr>
        <%
                } // End of while loop

            } catch (Exception e) {
                // Handle errors
                out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
                e.printStackTrace();

            } finally {
                // Close resources
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException se) {
                    se.printStackTrace();
                }
            }
        %>

        </tbody>
    </table>

</body>
</html>