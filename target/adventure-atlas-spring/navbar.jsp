<%@ page session="false" %>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%
    	HttpSession session = request.getSession(false);
    	boolean isLoggedIn = (session != null && session.getAttribute("USEROBJECT") != null);
	%>

<div class="container-fluid position-relative nav-bar p-0">
    <div class="container-lg position-relative p-0 px-lg-3" style="z-index: 9;">
        <nav class="navbar navbar-expand-lg bg-light navbar-light shadow-lg py-3 py-lg-0 pl-3 pl-lg-5">
            <a href="index.jsp" class="navbar-brand">
                <h1 class="m-0 text-primary"><span class="text-dark">TRAVEL</span>ER</h1>
            </a>
            <button type="button" class="navbar-toggler" data-toggle="collapse" data-target="#navbarCollapse">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-between px-3" id="navbarCollapse">
                <div class="navbar-nav ml-auto py-0">
                    
                    <% if (isLoggedIn) { %>
                    	<a href="home" class="nav-item nav-link active">Home</a>
                    	<a href="about.jsp" class="nav-item nav-link">About</a>
                    	<a href="contact.jsp" class="nav-item nav-link">Contact</a>
                    	<div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle active" data-toggle="dropdown">Pages</a>
                            <div class="dropdown-menu border-0 rounded-0 m-0">
                                <a href="createblog" class="dropdown-item active">Create Blogs</a>
                                <a href="allblogs" class="dropdown-item">Blogs</a>
                                <a href="myblogs" class="dropdown-item">My Blogs</a>
                            </div>
                        </div>
                        <a href="profile" class="nav-item nav-link">Profile</a>
                        <a href="logout" class="nav-item nav-link">Logout</a>
                    <% } else { %>
                    	<a href="home" class="nav-item nav-link active">Home</a>
                    	<a href="about.jsp" class="nav-item nav-link">About</a>
                    	<a href="contact.jsp" class="nav-item nav-link">Contact</a>
                        <a href="signin" class="nav-item nav-link">Sign-In</a>
                    <% } %>
                </div>
            </div>
        </nav>
    </div>
</div>


</body>
</html>