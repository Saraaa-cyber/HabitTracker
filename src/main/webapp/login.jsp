<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Personal Habit Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #d3cce3, #e9e4f0);
            font-family: 'Segoe UI', sans-serif;
        }

        .login-box {
            max-width: 400px;
            margin: 7% auto;
            padding: 2rem;
            background-color: white;
            border-radius: 1rem;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }

        .btn-purple {
            background-color: #6a0dad;
            color: white;
        }

        .btn-purple:hover {
            background-color: #590a8d;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="login-box">
            <h2 class="text-center mb-4">Login</h2>
            <%
			 String msg=(String)session.getAttribute("msg");
				if(msg!=null){
			%>
			<div class="alert alert-info text-center">
				<%=msg %>
			</div>
			<%
				session.setAttribute("msg",null);
				}
			%>
            <form action="Login" method="post">
                <div class="mb-3">
                    <label for="username" class="form-label">Username</label>
                    <input type="text" name="uname" class="form-control" id="username" required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" name="pass" class="form-control" id="password" required>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-purple">Login</button>
                </div>

                <div class="text-center mt-3">
                    <small>Don't have an account? <a href="register.jsp">Register here</a></small>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
