<%@page import="com.cognizant.AdventureAtlas.user.entity.User"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Users</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/adminSheet.css">
    
</head>
<body class="admin-body">

    <h1 class="page-title">All Users</h1>
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="action-link home-link">Back to Admin Dashboard</a><br/>
    <a href="${pageContext.request.contextPath}/admin/deleteUsers" class="action-link delete-link">Delete Users</a>
    
    <br/>
    
    <table class="user-table">
        <thead class="table-header">
            <tr>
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
                        <td class="table-data-cell"><%= user.getUserId() %></td>
                        <td class="table-data-cell"><%= user.getName() %></td>
                        <td class="table-data-cell"><%= user.getEmail() %></td>
                        <td class="table-data-cell"><%= user.getDob() %></td> 
                    </tr>
            <%
                    }
                } else {
            %>
                    <tr class="table-row no-data-row"><td colspan="4" class="table-data-cell no-data-message">No users found.</td></tr>
            <%
                }
            %>
        </tbody>
    </table>
        
</body>
</html>