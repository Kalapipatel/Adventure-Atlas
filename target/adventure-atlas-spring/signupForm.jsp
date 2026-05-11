<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Sign Up Form</title>
		<link rel="stylesheet" href="css/signup_style_sheet.css"/>
		
		<script>
	        document.addEventListener('DOMContentLoaded', function() {
	            const passwordInput = document.getElementById('password');
	            const confirmPasswordInput = document.getElementById('confirmpass');
	            const signupButton = document.querySelector('button[type="submit"]'); // Select the submit button
	            const passwordMismatchError = document.createElement('p'); // Create an element for the error message
	            passwordMismatchError.style.color = 'red';
	
	            const container = document.querySelector('.container form'); // Get the form container
	
	            if (container) {
	                container.appendChild(passwordMismatchError); // Add the error message element to the form
	            }
	
	            if (signupButton) {
	                signupButton.addEventListener('click', function(event) {
	                    if (passwordInput.value !== confirmPasswordInput.value) {
	                        event.preventDefault(); // Prevent form submission
	                        passwordMismatchError.textContent = "Your password and confirm password is not macthing.";
	                    } else {
	                        passwordMismatchError.textContent = ""; // Clear any previous error message
	                        // If passwords match, the form will submit as usual
	                    }
	                });
	            }
		            
	        });
    	</script>
	</head>
	<body>
		
		<div class="container">
        <h2>SIGN UP</h2>
        <form action="signup" method="post">
        	<label for="name">Name</label>
            <input type="text" id="name" name="name" placeholder="Type your Name" required><br/>
        
        	<label for="email">Email</label>
            <input type="text" id="email" name="email" placeholder="Type your Email" required><br/>
            
            <label for="dob">Date of Birth</label>
            <input type="date" id="dob" name="dob" placeholder="Type your Birthdate" required><br/><br/>
                      
            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Type your Password" required><br/>
            
            <label for="confirmpass">Confrim Password</label>
            <input type="password" id="confirmpass" name="confirmpass" placeholder="Confirm your Password" required><br/>
            
            <button type="submit">Sign Up Now</button>
        </form>
        
        <form action="signin" method="get">
        	<button type="submit">Go Back</button>
        </form>
        
    </div>
	</body>
</html>