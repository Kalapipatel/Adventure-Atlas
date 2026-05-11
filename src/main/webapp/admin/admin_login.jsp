<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        .error { color: red; }
    </style>
</head>
<body>
    <h1>Admin Login</h1>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <form action="${pageContext.request.contextPath}/admin/login" method="post">
        <label for="username">Username:</label><br>
        <input type="text" id="username" name="username" required><br><br>

        <label for="password">Password:</label><br>
        <input type="password" id="password" name="password" required><br><br>

        <input type="submit" value="Login">
    </form>

    <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
</body>
</html>