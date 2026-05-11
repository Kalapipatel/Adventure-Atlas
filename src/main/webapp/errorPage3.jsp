<%@ page isErrorPage="true"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Oops! Page Not Found</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f8f9;
            display: flex;
            justify-content: center;
            align-items: center;
            max-height: 90vh;
            margin: 0;
        }

        .error-container {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            padding: 40px;
            text-align: center;
        }

        .error-code {
            color: #2c3e50;
            font-size: 8em;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .error-message {
            color: #7f8c8d;
            font-size: 1.5em;
            margin-bottom: 25px;
        }

        .home-link {
            display: inline-block;
            padding: 12px 24px;
            background-color: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .home-link:hover {
            background-color: #2980b9;
        }

        .astronaut-container {
            position: relative;
            margin-bottom: 30px;
        }

        .astronaut {
            width: 250px;
            height: auto;
        }

        .floating {
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-15px); }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="astronaut-container">
            <img src="<%= request.getContextPath() %>/img/error404.jpg" alt="Broken Light Bulb" class="astronaut" >
        </div>
        <div class="error-code">404</div>
        <div class="error-message">Oops! The page you're looking for could not be found.</div>
        <a href="home" class="home-link">Go Back Home</a>
    </div>
</body>
</html>