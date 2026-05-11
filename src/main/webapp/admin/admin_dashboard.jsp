<%@page import="com.cognizant.AdventureAtlas.user.entity.User"%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/adminSheet.css">
</head>
<body>
    <h1>Welcome to the Admin Dashboard!</h1>
    <%
        // Check if user is logged in and is admin (though this page itself is protected by controller logic)
        Boolean isAdmin = (Boolean) session.getAttribute("isAdminLoggedIn");
        if (isAdmin != null && isAdmin) {
            
    %>
                
                <h2>From here you can manage blogs and users.</h2>
				<br>
                <h2>Admin Actions:</h2>
                
                <br><br>
                <a href="${pageContext.request.contextPath}/admin/viewallusers" class="admin-button">View All Users</a>

                <a href="${pageContext.request.contextPath}/admin/deleteUsers" class="admin-button delete-button">Delete Users</a>

                <a href="${pageContext.request.contextPath}/admin/deleteblogs" class="admin-button delete-button">Delete Blogs</a>
                <br><br>
                  
    
    <%
        } else{
    		
    %>
    	<a href="${pageContext.request.contextPath}/admin/login" class="admin-button delete-button">login</a>
    <%
        }
    %>
</body>
</html>