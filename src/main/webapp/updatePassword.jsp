<%@ page import="com.cognizant.AdventureAtlas.user.entity.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Password</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <link href="css/updatePasswordSheet.css" rel="stylesheet">
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const passwordInput = document.getElementById('newPassword');
            const confirmPasswordInput = document.getElementById('confirmNewPassword');
            const updateButton = document.querySelector('.update-button');
            const passwordMismatchError = document.createElement('p');
            passwordMismatchError.classList.add('error-message');

            const form = document.querySelector('form');
            if(form){
                 form.appendChild(passwordMismatchError);
            }


            if (updateButton) {
                updateButton.addEventListener('click', function(event) {
                    if (passwordInput.value !== confirmPasswordInput.value) {
                        event.preventDefault();
                        passwordMismatchError.textContent = "Passwords do not match.";
                    } else {
                        passwordMismatchError.textContent = "";
                        //  form.submit(); //removed this
                    }
                });
            }
        });
    </script>
    
</head>
<body>
    <%
        User user = (User) session.getAttribute("USEROBJECT");
        int userId = user.getUserId();
    %>
    
    <div class="container1">
        <h2 class="form-title">Update Password</h2>
        
        <form action="updatepassword" method="post">
            <div class="input-group">
                <label for="userId">User ID:</label>
                <input type="text" id="userId" name="userId" value="<%= userId %>" readonly>
            </div>
            
            <div class="input-group">
                <label for="newPassword">New Password:</label>
                <input type="password" id="newPassword" name="newPassword" placeholder="Enter new password" required>
            </div>
            
            <div class="input-group">
                <label for="confirmNewPassword">Confirm New Password:</label>
                <input type="password" id="confirmNewPassword" name="confirmNewPassword" placeholder="Confirm new password" required>
            </div>
            
            <button type="submit" class="update-button">Update Password</button>
        </form>
        
        <form action="profile" method="get">        
        	<button class="go-back-button" type="submit">Go Back</button>
        </form>
    </div>
</body>
</html>
