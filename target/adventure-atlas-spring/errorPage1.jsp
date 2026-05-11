<%@ page isErrorPage="true"%>
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Oops! Something Went Wrong</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f9e7e7; /* A slightly reddish, softer background */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }

        .error-container {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            padding: 40px;
            text-align: center;
        }

        .error-icon {
            color: #e74c3c; /* A more prominent error color */
            font-size: 5em;
            margin-bottom: 15px;
        }

        .error-type {
            color: #c0392b;
            font-size: 1.2em;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .error-message {
            color: #7f8c8d;
            font-size: 1.1em;
            margin-bottom: 25px;
        }

        .home-link {
            display: inline-block;
            padding: 12px 24px;
            background-color: #e74c3c; /* Matching the error icon */
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .home-link:hover {
            background-color: #c0392b;
        }

        .broken-bulb-container {
            position: relative;
            margin-bottom: 30px;
        }

        .broken-bulb {
            width: 80px;
            height: auto;
        }

        .shake {
            animation: shake 0.5s cubic-bezier(.36,.07,.19,.97) both infinite;
        }

        @keyframes shake {
            10%, 90% {
              transform: translate3d(-1px, 0, 0);
            }

            20%, 80% {
              transform: translate3d(2px, 0, 0);
            }

            30%, 50%, 70% {
              transform: translate3d(-4px, 0, 0);
            }

            40%, 60% {
              transform: translate3d(4px, 0, 0);
            }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="broken-bulb-container">
            <img src="<%= request.getContextPath() %>/img/broken_bulb.jpg" alt="Broken Light Bulb" class="broken-bulb shake">
        </div>
        <div class="error-type">Oops! A NullPointerException Occurred</div>
        <div class="error-message">It seems like we tried to access something that wasn't there. Don't worry, our team is likely looking into it!</div>
        <a href="home" class="home-link">Go Back Home</a>
    </div>
</body>
</html>