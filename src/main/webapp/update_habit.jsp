<%@page import="java.sql.Date"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	String min=null;
    String uname = (String) session.getAttribute("uname");
    if (uname == null) {
        response.sendRedirect("login.jsp");
    }
    List<Map<String, String>> hbs = new ArrayList<>();
   
    // Get today's date in yyyy-MM-dd format (required by HTML5 date input)
    java.time.LocalDate today = java.time.LocalDate.now();
    final String url = "jdbc:mysql://localhost:3306/habit_tracker";
    final String admin = "db_user";
    final String admin_pass = "db_pass";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url,admin,admin_pass);
        String s1 = "select id, habit_name,start_date from habits where uname=?";
        PreparedStatement p1 = con.prepareStatement(s1);
        p1.setString(1, uname);
        ResultSet rs = p1.executeQuery();
        while (rs.next()) {
            Map<String, String> hb = new HashMap<>();
            hb.put("id", rs.getString("id"));
            hb.put("name", rs.getString("habit_name"));
            
         /*   Date stdate = rs.getDate("start_date");
            LocalDate local=stdate.toLocalDate();
            String format=local.toString();
            hb.put("date", format);*/
            hbs.add(hb); 
        }
        rs.close();
        p1.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Habit Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            padding-top: 90px;
            background: linear-gradient(to right, #fbc2eb, #a6c1ee);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }

        .form-card {
            max-width: 500px;
            margin: auto;
            background: #ffffffcc;
            backdrop-filter: blur(8px);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
        }

        h4 {
            text-align: center;
            color: #6a1b9a;
            margin-bottom: 25px;
        }

        label {
            color: #333;
            font-weight: 500;
        }

        .form-select, .form-control {
            border-radius: 10px;
        }

        .btn-success {
            background-color: #6a1b9a;
            border: none;
            font-weight: 500;
        }

        .btn-success:hover {
            background-color: #4a116e;
        }

        .form-check-label {
            color: #444;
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
        }  text-decoration: underline;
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
    <div class="form-card mt-5">
        <h4>Update Habits</h4>
        <form action="UpdateHabit" method="post">
            <div class="mb-3">
                <label for="habit" class="form-label">Select Habit</label>
                <select id="habit" name="habit_id" class="form-select" required>
                    <option value="" selected disabled>-- Select Habit --</option>
                    <% for (Map<String, String> hb : hbs) { %>
                        <option value="<%= hb.get("id") %>"><%= hb.get("name") %></option>
                    <% 
                    min=hb.get("date");
                    } %>
                </select>
            </div>
            <div class="mb-3">
                <label for="status_date" class="form-label">Date</label>
                <input type="date" class="form-control" name="status_date" required min="<%= today %>">
            </div>
            <div class="mb-3">
                <label class="form-label">Status</label><br>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="status" value="Done" required>
                    <label class="form-check-label">Done</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" name="status" value="Missed" required>
                    <label class="form-check-label">Missed</label>
                </div>
            </div>
            <button type="submit" class="btn btn-success w-100">Update Status</button>
        </form>
    </div>
</body>
</html>
