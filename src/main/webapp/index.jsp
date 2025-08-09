<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome | Personal Habit Tracker</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }

        /* Gradient Navbar */
        .navbar-custom {
            background: linear-gradient(to right, #8e2de2, #4a00e0, #ff5fc4);
            padding-top: 1rem;
            padding-bottom: 4rem; /* taller navbar */
        }

        .navbar-brand, .nav-link {
            color: white !important;
            font-weight: 500;
        }
        .navbar-brand {
            font-weight: bold;
        }

        .intro-section {
            margin-top: 150px;
            padding: 40px 20px;
            text-align: center;
        }

        .intro-text {
            margin-bottom: 40px; /* space between text and image */
        }

        .intro-text h1 {
            color: #4a00e0;
        }

        .intro-text p {
            font-size: 1.2rem;
            color: #444;
        }

        .intro-section img {
            max-width: 400px;
            width: 100%;
            height: 350px;
            border-radius: 15px;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-custom fixed-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Habit Tracker</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
                    data-bs-target="#navbarNav" aria-controls="navbarNav" 
                    aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon" style="filter: invert(1);"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                    <li class="nav-item"><a class="nav-link" href="register.jsp">Register</a></li>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">About</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Introduction Section -->
    <div class="container intro-section" id="about">
        <div class="intro-text">
            <h1>Welcome to Your Personal Habit Tracker</h1>
            <p>
                This platform helps you build positive routines, track progress, and stay motivated.
                Whether you're trying to wake up early, exercise daily, or develop a new skill —
                our tracker supports your journey to self-improvement.
            </p>
            <p>
                Get started today to take control of your daily habits and design a better future.
            </p>
        </div>
        
        <img src="habit.jpg" alt="Habits Image" class="img-fluid">
    </div>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
