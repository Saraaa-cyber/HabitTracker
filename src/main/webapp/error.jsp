<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error Occurred</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            padding: 0;
            background-color: #afc5ff; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            align-items: center;
            color: #3a2356;
            text-align: center;
            padding-top: 60px;
            position: relative;
        }

        h2 {
            font-size: 3rem;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .subtext {
            font-size: 1.3rem;
            margin-bottom: 40px;
            color: #4f2f61;
        }

        .gif-container img {
		    width: 420px;
		    height: auto;
		    border-radius: 0; /* removed rounding */
		    box-shadow: none; /* removed shadow */
		    margin-bottom: 80px;
		    outline: 3px solid #afc5ff; /* acts like a border but blends in */
		}


        .btn-home {
            background-color: #3a2356;
            border: none;
            color: white;
            font-weight: 500;
            border-radius: 12px;
            padding: 12px 24px;
            font-size: 1rem;
            transition: background-color 0.3s ease;
            position: absolute;
            bottom: 40px;
        }

        .btn-home:hover {
            background-color: #4a0f5c;
        }
    </style>
</head>
<body>

    <h2>Error Occurred !!</h2>
    <div class="subtext">Something went wrong</div>

    <div class="gif-container">
        <img src="https://shorturl.at/Twtxw" alt="Cute Error Gif">
    </div>

    <a href="ViewHabits" class="btn btn-home">Go Back Home</a>

</body>
</html>
