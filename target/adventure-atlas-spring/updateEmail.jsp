<%@ page import="com.cognizant.AdventureAtlas.user.entity.User" %>
<%@ page import="com.cognizant.AdventureAtlas.user.service.UserService" %>  
<%@ page import="com.cognizant.AdventureAtlas.user.service.UserServiceImpl" %> 

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Email</title>
    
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
            <h1>Update Name</h1>
        </div>
        <div class="profile-info">
            <div class="info-row">
                <span class="info-label">User ID:</span>
                <span class="info-value" id="user_id">
                    <%= userId %>
                </span>
            </div>
            <div class="info-row">
            
                <span class="info-label">User Name:</span>
                <span class="info-value" id="username">
                
                	<%= userName %>
                    
                </span>
                                
            </div>
            
            <div class="info-row">
                <span class="info-label">Email:</span>
                
                <form action="updateemail" method="post">
           
                    <input type="text" name="userEmail" value=<%= email %>>          
                	<button class="edit-button" type="submit" >Edit Email</button>
                </form>
                    
                
                
            </div>
            <div class="info-row">
                <span class="info-label">Date of Birth:</span>
                <span class="info-value" id="dob">
                    <%= dob %>
                </span>
            </div>
        </div>
        
        <!-- onclick="redirectToProfileServlet() -->
        <form action="profile" method="get">
        	<button class="go-back-button" type="submit">Go Back</button>
        </form>
    </div>
</body>
</html>