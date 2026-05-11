<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.cognizant.AdventureAtlas.blog.entity.Blog"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Blogs</title>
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
			<div
				class="d-flex flex-column align-items-center justify-content-center"
				style="min-height: 400px">
				<h3 class="display-4 text-white text-uppercase">Blogs</h3>
				<div class="d-inline-flex text-white">
					<p class="m-0 text-uppercase">
						<a class="text-white" href="home">Home</a>
					</p>
					<i class="fa fa-angle-double-right pt-1 px-3"></i>
					<p class="m-0 text-uppercase">Blogs</p>
				</div>
			</div>
		</div>
	</div>
	<!-- Header End -->



	<!-- Blogs starts-->
	<%
	List<Blog> blogList = (List<Blog>) session.getAttribute("BLOGS");
	Integer currentPage = (Integer) request.getAttribute("currentPage");
	Integer totalPages = (Integer) request.getAttribute("totalPages");
	Integer totalBlogs = (Integer) request.getAttribute("totalBlogs");
	Integer blogsPerPage = (Integer) request.getAttribute("blogsPerPage");

	// Default values if attributes are not found (though controller should always set them)
	if (currentPage == null)
		currentPage = 1;
	if (totalPages == null)
		totalPages = 0;
	if (totalBlogs == null)
		totalBlogs = 0;
	if (blogsPerPage == null)
		blogsPerPage = 5; // Should match controller
	%>

	<div class="container-fluid py-5">
		<div class="container pt-5">

			<%-- Display dynamic information: "Showing blogs X - Y of Z" --%>
			<%
			if (blogList != null && !blogList.isEmpty()) {
				int startBlog = ((currentPage - 1) * blogsPerPage) + 1;
				int endBlog = startBlog + 4;
				
				if(currentPage == totalPages){
					endBlog = totalBlogs;
				}
			%>
			<div class="row mb-3">
				<div class="col-md-12">
					<p>
						Showing blogs <b><%=startBlog%> - <%=endBlog%></b> of <b><%=totalBlogs%></b>.
					</p>
					<p>
						Page <b><%=currentPage%></b> of <b><%=totalPages%></b>.
					</p>
				</div>
			</div>
			<%
			}
			%>

			<%
			if (blogList != null && !blogList.isEmpty()) {
				int firstBlog = ((currentPage - 1) * blogsPerPage) ;
				int lastBlog = firstBlog+5;
				
				if(currentPage == totalPages){
					lastBlog = totalBlogs;
				}
				
				for (int i = firstBlog; i < lastBlog; i++) {
					Blog blog = blogList.get(i);
					
					// --- Logic for blog image ---
					String blogImageSource = "img/about.jpg"; // Default/placeholder image
					String blogImageUrl = blog.getImageUrl();

					if (blogImageUrl != null && !blogImageUrl.trim().isEmpty()) {

						// Example: request.getContextPath() + "/blog_uploaded_image/" + filename
						blogImageSource = request.getContextPath() + blog.getImageUrl(); // Make sure this path is web accessible
					}
					// --- End of logic for blog image ---
			%>

			<h3>
				Image Path:
				<%=blogImageSource%></h3>
			<%-- For debugging image paths --%>
			<div class="row mb-5">
				<%-- Added mb-5 for spacing between blog entries --%>
				<div class="col-lg-6" style="min-height: 400px;">
					<%-- Reduced min-height slightly --%>
					<div class="position-relative h-100">
						<img class="position-absolute w-100 h-100"
							src="<%=blogImageSource%>" alt="<%=blogImageSource%>"
							style="object-fit: cover;">

					</div>
				</div>

				<div class="col-lg-6 pt-5 pb-lg-5">
					<div class="about-text bg-white p-4 p-lg-5 my-lg-5">
						<h2 class="mb-3"><%=blog.getTitle()%></h2>
						<p class="blog-content">
							<%
							String content = blog.getContent();
							if (content.length() > 200) {
								out.print(content.substring(0, 200) + "...");
							} else {
								out.print(content);
							}
							%>
						</p>

						<div class="row mb-4">
							<div class="col-6">
								<%-- Assuming these are placeholder images. If dynamic, fetch their paths too. --%>
								<img class="img-fluid" src="img/about-1.jpg" alt="">
							</div>
							<div class="col-6">
								<img class="img-fluid" src="img/about-2.jpg" alt="">
							</div>
						</div>

						<p class="blog-author">
							By:
							<%=blog.getUserName()%>
							Created at:
							<%=new java.text.SimpleDateFormat("MMM dd, yyyy HH:mm").format(blog.getCreatedAt())%>
						</p>
						<a href="viewblog?blogId=<%=blog.getBlogId()%>"
							class="btn btn-primary mt-2">Read More</a>
						<%-- Assuming a "viewblog" endpoint --%>
					</div>
				</div>
			</div>
			<%-- <br><br><br> --%>
			<%-- Removed excessive breaks, use margins/paddings instead --%>
			<%
			} // End of for loop
			} else {
			%>
			<div class="row">
				<div class="col-md-12 text-center">
					<p class="no-blogs" style="font-size: 1.2em; color: #777;">No
						blogs available yet. 😟</p>
				</div>
			</div>
			<%
			}
			%>

		</div>
	</div>


	<%-- ... (previous JSP code: blog listing, etc.) ... --%>
	<%-- ... (retrieve pagination variables: currentPage, totalPages, etc. as before) ... --%>

	<div class="container mt-5">
		<div class="row">
			<div class="col-md-12">
				<%
				if (totalPages > 0) { // Only show pagination if there are pages
				%>
				<nav aria-label="Blog pagination">
					<ul class="pagination justify-content-center">
						<%-- "Previous" Link --%>
						<li class="page-item <%=(currentPage == 1) ? "disabled" : ""%>">
							<a class="page-link"
							href="allblogs?page=<%=(currentPage - 1)%>"
							<%=(currentPage == 1) ? "tabindex='-1' aria-disabled='true'" : ""%>>Previous</a>
						</li>

						<%-- Page Number Links with Ellipsis --%>
						<%
						int maxPagesToShow = 5; // Max number of page links to show (excluding Prev/Next, including ellipsis)
						int sidePages = (maxPagesToShow - 1) / 2; // Number of pages to show on each side of current page (if possible)

						// Variables for pagination window
						int startPage;
						int endPage;

						if (totalPages <= maxPagesToShow) {
							// Less than or equal to maxPagesToShow, so show all pages
							startPage = 1;
							endPage = totalPages;
						} else {
							// More pages than maxPagesToShow, so calculate window with ellipsis
							if (currentPage <= sidePages + 1) {
								// Current page is near the beginning
								startPage = 1;
								endPage = maxPagesToShow - 1; // -1 to make space for ending ellipsis if needed
							} else if (currentPage >= totalPages - sidePages) {
								// Current page is near the end
								startPage = totalPages - maxPagesToShow + 2; // +2 to make space for starting ellipsis
								endPage = totalPages;
							} else {
								// Current page is somewhere in the middle
								startPage = currentPage - sidePages;
								endPage = currentPage + sidePages;
							}
						}
						%>

						<%-- Link to First Page and Ellipsis (if needed) --%>
						<%
						if (startPage > 1) {
						%>
						<li class="page-item"><a class="page-link"
							href="allblogs?page=1">1</a></li>
						<%
						if (startPage > 2) { // Show ellipsis if there's a gap after the first page link
						%>
						<li class="page-item disabled"><span class="page-link">...</span></li>
						<%
						}
						%>
						<%
						}
						%>

						<%-- Page links in the calculated window --%>
						<%
						for (int i = startPage; i <= endPage; i++) {
						%>
						<%
						if (i > 0 && i <= totalPages) { // Ensure 'i' is a valid page number
						%>
						<li class="page-item <%=(i == currentPage) ? "active" : ""%>">
							<a class="page-link" href="allblogs?page=<%=i%>"><%=i%></a>
						</li>
						<%
						}
						%>
						<%
						}
						%>

						<%-- Ellipsis and Link to Last Page (if needed) --%>
						<%
						if (endPage < totalPages) {
						%>
						<%
						if (endPage < totalPages - 1) { // Show ellipsis if there's a gap before the last page link
						%>
						<li class="page-item disabled"><span class="page-link">...</span></li>
						<%
						}
						%>
						<li class="page-item"><a class="page-link"
							href="allblogs?page=<%=totalPages%>"><%=totalPages%></a></li>
						<%
						}
						%>

						<%-- "Next" Link --%>
						<li
							class="page-item <%=(currentPage == totalPages || totalPages == 0) ? "disabled" : ""%>">
							<a class="page-link"
							href="allblogs?page=<%=(currentPage + 1)%>"
							<%=(currentPage == totalPages || totalPages == 0) ? "tabindex='-1' aria-disabled='true'" : ""%>>Next</a>
						</li>
					</ul>
				</nav>
				<%
				} // End: if (totalPages > 0)
				%>
			</div>
		</div>
	</div>
	<%-- ... (rest of your JSP) ... --%>
	<!-- Blogs End -->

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
