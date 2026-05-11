<%@page import="com.cognizant.AdventureAtlas.user.entity.User"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

		<br/>
		<a href="#">Delete Users</a><br/><br/>
		
		<table border="1" width="100%">
			<tr>
				<th>User Id</th>
				<th>User name</th>
				<th>Email</th>
				<th>Date of Birth</th>
				
			</tr>
			
		<%
			List<User> userList = (List) session.getAttribute("USERLIST");

			if (userList != null && !userList.isEmpty()) {
				for (User user: userList) {
					
		%>
		
			<tr>
				<td><%= user.getUserId() %></td>
				<td><%= user.getName() %></td>
				<td><%= user.getEmail() %></td>
				<td><%= user.getDob() %></td>
			</tr>
		<%
					
				}
			} else {
		%>
			<tr><td colspan="6">No User found.</td></tr>
		<%
			}
		%>

</body>
</html>