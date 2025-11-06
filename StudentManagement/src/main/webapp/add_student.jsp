<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Student</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        form { 
            border: 1px solid #ccc; 
            padding: 20px; 
            border-radius: 8px; 
            max-width: 500px; 
        }
        p { margin-bottom: 15px; }
        label { 
            display: block; 
            margin-bottom: 5px; 
            font-weight: bold; 
        }
        input[type="text"], input[type="email"] { 
            width: 95%; 
            padding: 8px; 
            border: 1px solid #ddd; 
            border-radius: 4px; 
        }
        button { 
            padding: 10px 15px; 
            background-color: #007bff; 
            color: white; 
            border: none; 
            border-radius: 4px; 
            cursor: pointer; 
        }
        a { 
            text-decoration: none; 
            margin-left: 10px; 
            padding: 10px 15px;
            background-color: #f0f0f0;
            border: 1px solid #ccc;
            color: black;
            border-radius: 4px;
        }
    </style>
</head>
<body>

    <h2>Add a New Student</h2>
    <h2>Student Management</h2>

    <%-- ĐOẠN MÃ BẠN VỪA DÁN --%>
    <%
        String addSuccess = request.getParameter("addSuccess");
        if ("true".equals(addSuccess)) {
    %>
        <p style="color:green; font-weight:bold;">New student added successfully!</p>
    <%
        }
    %> 
    <table border="1"> 
    <%
        String errorMessage = (String) request.getAttribute("errorMessage");
        if (errorMessage != null && !errorMessage.isEmpty()) {
    %>
        <p style="color:red; font-weight:bold;"><%= errorMessage %></p>
    <%
        }
    %>
    <form action="process_add.jsp" method="POST">
    <form action="process_add.jsp" method="POST">
        
        <p>
            <label for="studentCode">Student Code:</label>
            <input type="text" id="studentCode" name="studentCode" required> 
            <%-- 'name' is very important. 'required' is for validation --%>
        </p>
        
        <p>
            <label for="fullName">Full Name:</label>
            <input type="text" id="fullName" name="fullName" required>
            <%-- 'required' is for validation --%>
        </p>

        <p>
            <label for="email">Email:</label>
            <input type="email" id="email" name="email">
            <%-- 'type="email"' is for validation --%>
        </p>

        <p>
            <label for="major">Major:</label>
            <input type="text" id="major" name="major">
        </p>

        <p>
            <%-- Submit button (sends the Form) --%>
            <button type="submit">Save Student</button>
            
            <%-- Cancel button (links back to the list page) --%>
            <a href="list_students.jsp">Cancel</a>
        </p>

    </form>

</body>
</html>