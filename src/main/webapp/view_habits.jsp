<%@page import="com.mysql.cj.Session"%>
<%@page import="jakarta.servlet.http.HttpSession"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*" %>

    <%
    String uname=(String)session.getAttribute("uname");
    if(uname==null){
    	response.sendRedirect("login.jsp");
    	return;
    }
    %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Habits</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<style>
.no-link-style {
    color: inherit;
    text-decoration: none;
}
.no-link-style:hover {
    text-decoration: underline; /* optional, if you want underline on hover */
    color: #4a148c; /* optional: a subtle color change on hover */
}
        body {
    padding-top: 70px;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
     background: linear-gradient(to right, #fbc2eb, #a6c1ee);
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

        h2 {
            text-align: center;
            margin-top: 2rem;
            color: #4a148c;
        }

        table {
            width: 90%;
            margin: 2rem auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 1rem;
            text-align: center;
            border-bottom: 1px solid #ccc;
        }

        th {
            background-color: #ede7f6;
            color: #4a148c;
        }

        tr:hover {
            background-color: #f3e5f5;
        }

        p {
            text-align: center;
            font-size: 1.1rem;
            color: #555;
        }

        p a {
            color: #6a1b9a;
            text-decoration: none;
            font-weight: bold;
        }

        p a:hover {
            text-decoration: underline;
        }
    </style>
<body>

	<div class="nav">
		Welcome,<%=uname%>
		<a href="add_habit.jsp">Add Habit</a>
		<a href="update_habit.jsp">Update Habit</a>
	
		<a href="ViewHabits">View Habits</a>
		<a href="Logout">Logout</a>
	</div>
	
	<h2>Your Habits Summary</h2>
	<%
	    String msg = (String) session.getAttribute("msg");
	    if (msg != null) {
	%>
				<div class="container mt-3">
		    <div class="alert alert-info text-center">
		        <%= msg %>
		    </div>
		</div>


	<%
	        session.removeAttribute("msg");
	    }
	%>
	
	
	<%
	List<Map<String,String>> habits=(List<Map<String,String>>)request.getAttribute("habits");
	if((habits==null) || habits.isEmpty()){
	%>
	<p>No habits Found <a href="add_habit.jsp">Add Your New Habit</a></p>
	
	 <div style="text-align:center; margin-top: 20px;">
        
        <img src="https://media4.giphy.com/media/v1.Y2lkPTc5MGI3NjExZzFhNWZ2N2JraTZ6eG5jd2FpZ2E0aTZpMDFwZGhtbHo2N3RudmVoZyZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/l49K1Ji6TJWSQkOqc/giphy.gif" alt="No habits" style="width:700px; max-width:90%; border-radius: 10px;" />
        
    </div>
	<%
	}else{
	%>
	
		<table>
			<tr>
				<th>Habit</th>
				<th>Total Days</th>
				<th>Completed Days</th>
				<th>Streak</th>
				<th>Compeletion %</th>
			</tr>
		
		<%
			for(Map<String,String>habit :habits){ %>
				<tr>
					<td>
					<a href="HabitDetails?id=<%= habit.get("id") %>" class="no-link-style">
					<%=habit.get("habit_name") %>
					</a>
					</td>
					<td><%=habit.get("total_days") %></td>
					<td><%=habit.get("completed_days") %></td>
					<td><%=habit.get("streak") %></td>
					<td><%=habit.get("percentage") %></td>
				</tr>
			<%} %>
		
		</table>
	
	<%} %>
</body>
</html>























