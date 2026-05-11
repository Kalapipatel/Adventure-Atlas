<%@ page isErrorPage="true"%>
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Oops! Invalid Input</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f0f8ff; /* Light blueish background */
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
            color: #ffa07a; /* Light salmon color */
            font-size: 5em;
            margin-bottom: 15px;
        }

        .error-type {
            color: #ff7f50; /* Coral color */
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
            background-color: #ff7f50; /* Matching the error type */
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .home-link:hover {
            background-color: #f46a3e;
        }

        .puzzle-container {
            position: relative;
            margin-bottom: 30px;
        }

        .puzzle-piece {
            width: 70px;
            height: auto;
        }

        .misplaced {
            animation: nudge 1s ease-in-out infinite alternate;
        }

        @keyframes nudge {
            from { transform: translateX(0); }
            to { transform: translateX(10px); }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="puzzle-container">
            <img src="https://i.imgur.com/74981sL.png" alt="Puzzle Piece" class="puzzle-piece misplaced">
        </div>
        <div class="error-type">Oops! Invalid Number Format</div>
        <div class="error-message">It looks like the input we received wasn't in the expected number format. Please double-check the information you entered.</div>
        <a href="home" class="home-link">Go Back Home</a>
    </div>
</body>
</html>