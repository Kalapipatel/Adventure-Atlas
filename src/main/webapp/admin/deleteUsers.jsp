<%@page import="java.util.List"%>
<%@page import="com.cognizant.AdventureAtlas.user.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>Delete users</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/adminSheet.css">
	
</head>
<body>
	
	<h1>Delete Users</h1>
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="home-link">Back to Admin Dashboard</a><br/>
    <br/>
	
	<form action="${pageContext.request.contextPath}/admin/deleteUsers" method="post">
		<table border="1" width="100%">
			<thead class="table-header">
			<tr>
                <th class="table-header-cell"></th>
                <th class="table-header-cell">User ID</th>
                <th class="table-header-cell">Username</th>
                <th class="table-header-cell">Email</th>
                <th class="table-header-cell">Date of Birth</th>
            </tr>
            </thead>
			
			<tbody class="table-body">
            <%
                // Retrieve the list of users from the session
                List<User> userList = (List<User>) session.getAttribute("USERLIST");

                if (userList != null && !userList.isEmpty()) {
                    for (User user : userList) {
            %>
                    
                    <tr class="table-row">
                    	<td><input type="checkbox" name="userIds" value="<%= user.getUserId() %>"></td>
                        <td class="table-data-cell"><%= user.getUserId() %></td>
                        <td class="table-data-cell"><%= user.getName() %></td>
                        <td class="table-data-cell"><%= user.getEmail() %></td>
                        <td class="table-data-cell"><%= user.getDob() %></td> 
                    </tr>
            <%
                    }
                } else {
            %>
                    <tr><td colspan="5">No users found.</td></tr>
            <%
                }
            %>
        	</tbody>
        	
			
		</table>
		<br/>
		<button type="submit">Delete Selected Employees</button>
	</form>
</body>
</html>