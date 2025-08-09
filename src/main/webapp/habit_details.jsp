<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    Map<String,String> habitDetails=(Map<String,String>)request.getAttribute("habitDetails");
if (habitDetails == null) {
    response.sendRedirect("ViewHabits");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Habit Details - <%= habitDetails.get("habit_name") %></title>
    
    <!-- Bootstrap Icons CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        margin: 0;
        padding: 40px 0;
        background: linear-gradient(to right, #eeceda, #b49ecf); /* soft mauve-pink fade */
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        min-height: 100vh;
    }

    .card-box {
        max-width: 650px;
        margin: auto;
        background: rgba(255, 255, 255, 0.88);
        backdrop-filter: blur(12px);
        border-radius: 20px;
        padding: 40px 30px;
        box-shadow: 0 10px 35px rgba(64, 25, 80, 0.15); /* slight purple shadow */
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #7b1fa2; /* deeper purple tone */
    }

    table {
        background-color: #fff;
        border-radius: 12px;
        overflow: hidden;
    }

    th {
        width: 40%;
        background-color: #f3d0f0;
        color: #6a1b9a;
        padding: 12px;
    }

    td {
        background-color: #f9e6fc;
        padding: 12px;
        color: #333;
    }

    .btn-primary {
        background-color: #8e24aa;
        border: none;
        font-weight: 500;
    }

    .btn-primary:hover {
        background-color: #6a1b9a;
    }

    .btn {
        display: block;
        width: 100%;
        margin-top: 20px;
        border-radius: 10px;
    }
</style>

</head>
<body>
    <div class="card-box">
    	 <a href="DeleteHabit?id=<%= habitDetails.get("id") %>" 
       onclick="return confirm('Are you sure you want to delete this habit?');"
       class="position-absolute top-0 end-0 m-3 "
       style="color: black;"
       title="Delete Habit">
        <i class="bi bi-trash3-fill fs-5"></i>
    </a>
        <h2>Habit Details: <%= habitDetails.get("habit_name") %></h2>
        <table class="table table-bordered">
            <tr><th>Description</th><td><%= habitDetails.get("description") != null ? habitDetails.get("description") : "No description" %></td></tr>
            <tr><th>Start Date</th><td><%= habitDetails.get("start_date") %></td></tr>
            <tr><th>Total Days</th><td><%= habitDetails.get("total_days") %></td></tr>
            <tr><th>Completed Days</th><td><%= habitDetails.get("completed_days") %></td></tr>
            <tr><th>Streak</th><td><%= habitDetails.get("streak") %></td></tr>
            <tr><th>Completion %</th><td><%= habitDetails.get("percentage") %></td></tr>
        </table>
        <a href="ViewHabits" class="btn btn-primary">Back to Habits</a>
    </div>
</body>
</html>
