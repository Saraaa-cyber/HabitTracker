<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
   
    String uname = (String) session.getAttribute("uname");
    if (uname == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%
    // Get today's date in yyyy-MM-dd format (required by HTML5 date input)
    java.time.LocalDate today = java.time.LocalDate.now();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Habit</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding-top: 90px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #fbc2eb, #a6c1ee);
            min-height: 100vh;
        }

        .nav {
            background: #ffffffdd;
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 999;
        }

        .nav strong {
            color: #444;
            font-size: 1rem;
        }

        .nav a {
            margin-left: 1.5rem;
            color: #6a1b9a;
            text-decoration: none;
            font-weight: 500;
        }

        .nav a:hover {
            text-decoration: underline;
        }

        .form-container {
            max-width: 600px;
            margin: auto;
            background: #ffffffcc;
            backdrop-filter: blur(4px);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.2);
        }

        h3 {
            text-align: center;
            color: #6a1b9a;
            margin-bottom: 25px;
        }

        label {
            color: #333;
        }

        .btn-primary {
            background-color: #6a1b9a;
            border: none;
        }

        .btn-primary:hover {
            background-color: #4a116e;
        }
    </style>
</head>
<body>

<div class="nav">
		Welcome, <%=uname%>
		<a href="add_habit.jsp">Add Habit</a>
		<a href="update_habit.jsp">Update Habit</a>
		<a href="ViewHabits">View Habits</a>
		<a href="Logout">Logout</a>
	</div>

<div class="container form-container">
    <h3 class="text-center">Add New Habit</h3>
    <form action="AddHabit" method="post">
        <div class="mb-3">
            <label for="habit_name" class="form-label">Habit Name</label>
            <input type="text" class="form-control" id="habit_name" name="habit_name" required>
        </div>
        <div class="mb-3">
            <label for="description" class="form-label">Habit Description</label>
            <textarea class="form-control" id="description" name="description" rows="3" required></textarea>
        </div>
        <div class="mb-3">
            <label for="start_date" class="form-label">Start Date</label>
            <input type="date" class="form-control" id="start_date" name="start_date" required min="<%= today %>" onkeydown="return false;">
        </div>
        
        
        <button type="submit" class="btn btn-primary w-100">Add Habit</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
