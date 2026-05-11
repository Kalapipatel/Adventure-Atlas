<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.cognizant.AdventureAtlas.blog.entity.Blog"%>
<%@ page import="com.cognizant.AdventureAtlas.user.entity.User"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Blogs</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link href="img/favicon.ico" rel="icon">

<link rel="preconnect" href="https://fonts.gstatic.com">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css"
	rel="stylesheet">

<link href="lib/owlcarousel/assets/owl.carousel.min.css"
	rel="stylesheet">
<link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css"
	rel="stylesheet" />

<link href="css/style.css" rel="stylesheet">
<link href="css/blogPages.css" rel="stylesheet">

</head>


<body>
	<div class="container-fluid bg-light pt-3 d-none d-lg-block">
		<div class="container">
			<div class="row">
				<div class="col-lg-6 text-center text-lg-left mb-2 mb-lg-0">
					<div class="d-inline-flex align-items-center">
						<p>
							<i class="fa fa-envelope mr-2"></i>kalapivadariya03@gmail.com
						</p>
						<p class="text-body px-3">|</p>
						<p>
							<i class="fa fa-phone-alt mr-2"></i>+91 9429775285
						</p>
					</div>
				</div>
				<div class="col-lg-6 text-center text-lg-right">
					<div class="d-inline-flex align-items-center">
						<a class="text-primary px-3" href=""> <i
							class="fab fa-facebook-f"></i>
						</a> <a class="text-primary px-3" href=""> <i
							class="fab fa-twitter"></i>
						</a> <a class="text-primary px-3" href=""> <i
							class="fab fa-linkedin-in"></i>
						</a> <a class="text-primary px-3" href=""> <i
							class="fab fa-instagram"></i>
						</a> <a class="text-primary pl-3" href=""> <i
							class="fab fa-youtube"></i>
						</a>
					</div>
				</div>
			</div>
		</div>
	</div>


	<jsp:include page="navbar.jsp" />

	
	<!-- Header Start -->
    <div class="container-fluid page-header">
        <div class="container">
            <div class="d-flex flex-column align-items-center justify-content-center" style="min-height: 400px">
                <h3 class="display-4 text-white text-uppercase">My Blogs</h3>
                <div class="d-inline-flex text-white">
                    <p class="m-0 text-uppercase"><a class="text-white" href="home">Home</a></p>
                    <i class="fa fa-angle-double-right pt-1 px-3"></i>
                    <p class="m-0 text-uppercase">My Blogs</p>
                </div>
            </div>
        </div>
    </div>
    <!-- Header End -->
	
	<br><br>
	<p>
	Delete Your blogs : <a href="deleteblogs">Delete Blogs</a>
	</p>
	
	    
    
    <div class="user-blogs-container container-fluid py-5">
    <div class="user-blogs-wrapper container pt-5">
        <%
            User user = (User) session.getAttribute("USEROBJECT");
            int user_id = user.getUserId();

            List<Blog> blogList = (List<Blog>) session.getAttribute("BLOGS");
            if (blogList != null && !blogList.isEmpty()) {
        %>
        <div class="user-blogs-table">
            <%
                for (Blog blog : blogList) {
                    if (blog.getUserId() == user_id) {
            %>
            <div class="user-blogs-row">
                <div class="user-blogs-cell blog-id"><%= blog.getBlogId() %></div>
                <div class="user-blogs-cell blog-title"><%= blog.getTitle() %></div>
                <div class="user-blogs-cell blog-content">
                    <%
                        String content = blog.getContent();
                        if (content.length() > 200) {
                            out.print(content.substring(0, 200) + "...");
                        } else {
                            out.print(content);
                        }
                    %>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>
        <%
            } else {
        %>
        <p class="no-blogs">No blogs available yet.</p>
        <%
            }
        %>
    </div>
</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
		crossorigin="anonymous"></script>
	<script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
	<script
		src="https://cdnjs.cloudflare.com/ajax/libs/jquery-easing/1.4.1/jquery.easing.min.js"></script>
	<script src="lib/wow/wow.min.js"></script>
	<script src="lib/easing/easing.min.js"></script>
	<script src="lib/waypoints/waypoints.min.js"></script>
	<script src="lib/owlcarousel/owl.carousel.min.js"></script>
	<script src="lib/tempusdominus/js/moment.min.js"></script>
	<script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
	<script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>
	<script src="mail/jqBootstrapValidation.min.js"></script>
	<script src="mail/contact.js"></script>
	<script src="js/main.js"></script>


</body>
</html>
