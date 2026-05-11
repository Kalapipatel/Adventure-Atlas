<%@page import="com.cognizant.AdventureAtlas.user.entity.User"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.cognizant.AdventureAtlas.blog.entity.Blog" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Blog List</title>
</head>

<body>
	<a href="home">Site Home</a><br/><br/>
	
	<form action="deleteblogs" method="post">
		<table border="1" width="100%">
			<tr>
				<th>Select</th>
				<th>Blog ID</th>
				<th>Title</th>
				<th>Content</th>
				
			</tr>
		
		
		<%
			User user = (User) session.getAttribute("USEROBJECT");
        	int user_id = user.getUserId();
        
			List<Blog> blogList = (List) session.getAttribute("BLOGS");

			if (blogList != null && !blogList.isEmpty()) {
				for (Blog blog : blogList) {
					if (blog.getUserId() == user_id) {
		%>
			<tr>
				<td><input type="checkbox" name="blogIds" value="<%= blog.getBlogId() %>"></td>
				<td><%= blog.getBlogId() %></td>
				<td><%= blog.getTitle() %></td>
				<td><%= blog.getContent() %></td>
			</tr>
		<%
					}
				}
			} else {
		%>
			<tr><td colspan="6">No employees found.</td></tr>
		<%
			}
		%>

		</table>
		<br/>
		<button type="submit">Delete Selected Blogs</button>
	</form>
		
</body>
</html>