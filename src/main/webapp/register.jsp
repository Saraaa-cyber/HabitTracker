<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Personal Habit Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #fbc2eb, #a6c1ee);
            font-family: 'Segoe UI', sans-serif;
        }

        .register-box {
            max-width: 500px;
            margin: 5% auto;
            padding: 2rem;
            background-color: white;
            border-radius: 1rem;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }

        .btn-pink {
            background-color: #b83280;
            color: white;
        }

        .btn-pink:hover {
            background-color: #9b2a6f;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="register-box">
            <h2 class="text-center mb-4">Register</h2>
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
            <form action="Register" method="post">
                <div class="mb-3">
                    <label for="username" class="form-label">Username </label>
                    <input type="text" name="uname" class="form-control" id="username" required>
                </div>

                <div class="mb-3">
                    <label for="email" class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" id="email" required>
                </div>

                <div class="mb-3">
                    <label for="contact" class="form-label">Contact</label>
                    <input type="text" name="contact" class="form-control" id="contact" required>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" name="pass" class="form-control" id="password" required>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-pink">Register</button>
                </div>

                <div class="text-center mt-3">
                    <small>Already a user? <a href="login.jsp">Login here</a></small>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
