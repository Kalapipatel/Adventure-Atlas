<%@ page import="com.cognizant.AdventureAtlas.user.entity.User"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<link href="css/profileSheet.css" rel="stylesheet">

</head>
<body>
	<%

		User user = (User) session.getAttribute("USEROBJECT");
		int userId = user.getUserId();
	 	String userName = user.getName();
	 	String email = user.getEmail();
	 	String dob = user.getDob();
	 	
	
	%>

	<div class="profile-container">
		<div class="profile-header">
			<h1>User Profile</h1>
		</div>
		<div class="profile-info">
			<div class="info-row">
				<span class="info-label">User ID:</span> <span class="info-value"
					id="user_id"> <%= userId %>
				</span>
			</div>
			<div class="info-row">
				<span class="info-label">User Name:</span> <span class="info-value"
					id="username"> <%= userName %>

				</span>

				<form action="updatename">
					<button class="edit-button" type="submit">Edit Name</button>
				</form>
			</div>


			<div class="info-row">
				<span class="info-label">Email:</span> <span class="info-value"
					id="email"> <%= email %>

				</span>

				<form action="updateemail">
					<button class="edit-button" type="submit">Edit Email</button>
				</form>
			</div>
			<div class="info-row">
				<span class="info-label">Date of Birth:</span> <span
					class="info-value" id="dob"> <%= dob %>
				</span>
			</div>
		</div>

		<form action="updatepassword">
			<button class="change-password-button" type="submit">Change
				Password</button>
		</form>


		<form action="home" method="get">
			<button class="go-back-button" type="submit">Go Back</button>
		</form>
		
		<br><br>
		<% 
			String nameUpdateStatus = (String) request.getAttribute("NAMEUPDATESTATUS");
			if (nameUpdateStatus != null) {
				if (nameUpdateStatus.equals("yes")) {
		%>
		
				<font color="green">Name changed successfully.</font>
		
		<% 
				} else {	
		%>
		
				<font color="red">Error updating Name.</font>
		
		<% 
				}
			}
		%>
		
		
		<% 
			String emailUpdateStatus = (String) request.getAttribute("EMAILUPDATESTATUS");
			if (emailUpdateStatus != null) {
				if (emailUpdateStatus.equals("yes")) {
		%>
		
				<font color="green">Email changed successfully.</font>
		
		<% 
				} else {	
		%>
		
				<font color="red">Error updating Email.</font>
		
		<% 
				}
			}
		%>
		

		<% 
			String passwordUpdateStatus = (String) request.getAttribute("PASSWORDUPDATESTATUS");
			if (passwordUpdateStatus != null) {
				if (passwordUpdateStatus.equals("yes")) {
		%>
		
				<font color="green">Password changed successfully.</font>
		
		<% 
				} else {	
		%>
		
				<font color="red">Error updating password.</font>
		
		<% 
				}
			}
		%>
		
	</div>
</body>
</html>