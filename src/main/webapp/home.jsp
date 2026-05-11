<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.cognizant.AdventureAtlas.blog.entity.Blog"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>TRAVELER - Free Travel Website Template</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="Free HTML Templates" name="keywords">
    <meta content="Free HTML Templates" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet"> 

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    
    
	<link href="css/style.css" rel="stylesheet">

</head>

<body>

    <!-- Topbar Start -->
	   	<jsp:include page="snippets/topbar.jsp" />
    <!-- Topbar End -->


    <!-- Navbar Start -->
    	<jsp:include page="snippets/navbar.jsp" />
    <!-- Navbar End -->


    <!-- Carousel Start -->
    <div class="container-fluid p-0">
        <div id="header-carousel" class="carousel slide" data-ride="carousel">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img class="w-100" src="img/carousel-1.jpg" alt="Image">
                    <div class="carousel-caption d-flex flex-column align-items-center justify-content-center">
                        <div class="p-3" style="max-width: 900px;">
                            <h4 class="text-white text-uppercase mb-md-3">Tours & Travel</h4>
                            <h1 class="display-3 text-white mb-md-4">Let's Discover The World Together</h1>

                        </div>
                    </div>
                </div>
                <div class="carousel-item">
                    <img class="w-100" src="img/carousel-2.jpg" alt="Image">
                    <div class="carousel-caption d-flex flex-column align-items-center justify-content-center">
                        <div class="p-3" style="max-width: 900px;">
                            <h4 class="text-white text-uppercase mb-md-3">Tours & Travel</h4>
                            <h1 class="display-3 text-white mb-md-4">Discover Amazing Places With Us</h1>

                        </div>
                    </div>
                </div>
            </div>
            <a class="carousel-control-prev" href="#header-carousel" data-slide="prev">
                <div class="btn btn-dark" style="width: 45px; height: 45px;">
                    <span class="carousel-control-prev-icon mb-n2"></span>
                </div>
            </a>
            <a class="carousel-control-next" href="#header-carousel" data-slide="next">
                <div class="btn btn-dark" style="width: 45px; height: 45px;">
                    <span class="carousel-control-next-icon mb-n2"></span>
                </div>
            </a>
        </div>
    </div>
    <!-- Carousel End -->


    <!-- Booking Start -->

    <!-- Booking End -->

    <%
            List<Blog> blogList = (List<Blog>) session.getAttribute("BLOGS");
            if (blogList != null && !blogList.isEmpty()) {

                    Blog blog1 = blogList.get(0);
                    Blog blog2 = blogList.get(0);
                    Blog blog3 = blogList.get(0);


                    SimpleDateFormat dayFormat = new SimpleDateFormat("dd");
                    SimpleDateFormat monthFormat = new SimpleDateFormat("MMM");
     %>

	<!-- Blog Start -->
    <div class="container-fluid py-5">
        <div class="container pt-5 pb-3">
            <div class="text-center mb-3 pb-3">
                <h6 class="text-primary text-uppercase" style="letter-spacing: 5px;">Our Blog</h6>
                <h1>Latest From Our Blog</h1>
            </div>
            <div class="row pb-3">

                <%
                	String blogImageSource1 = "img/blog-1.jpg";
                	String blogImageSource2 = "img/blog-2.jpg";
                	String blogImageSource3 = "img/blog-3.jpg";

                	String blogImageUrl1 = blog1.getImageUrl();
                	String blogImageUrl2 = blog2.getImageUrl();
                	String blogImageUrl3 = blog3.getImageUrl();

                	if (blogImageUrl1 != null && !blogImageUrl1.trim().isEmpty()) {
						blogImageSource1 = request.getContextPath() + blog1.getImageUrl();
					}
                	if (blogImageUrl2 != null && !blogImageUrl2.trim().isEmpty()) {
						blogImageSource2 = request.getContextPath() + blog2.getImageUrl();
					}
                	if (blogImageUrl3 != null && !blogImageUrl3.trim().isEmpty()) {
						blogImageSource3 = request.getContextPath() + blog3.getImageUrl();
					}
                %>
                <div class="col-lg-4 col-md-6 mb-4 pb-2">
                    <div class="blog-item">
                        <div class="position-relative">
                            <img class="img-fluid w-100" src="<%= blogImageSource1 %>" alt="<%=blogImageSource1%>"
                            style="max-width: 510px; max-height: 340px;">
                            <div class="blog-date">
                                <h6 class="font-weight-bold mb-n1"><%= dayFormat.format(blog1.getCreatedAt())%></h6>
                                <small class="text-white text-uppercase"><%= monthFormat.format(blog1.getCreatedAt()) %></small>
                            </div>
                        </div>
                        <div class="bg-white p-4">
                            <div class="d-flex mb-2">
                                <a class="text-primary text-uppercase text-decoration-none" href="">Tours & Travel</a>
                            </div>
                            <a class="h5 m-0 text-decoration-none" href="viewblog?blogId=<%=blog1.getBlogId()%>"><%= blog1.getTitle() %></a>
                        </div>
                    </div>
                </div>


                <div class="col-lg-4 col-md-6 mb-4 pb-2">
                    <div class="blog-item">
                        <div class="position-relative">
                            <img class="img-fluid w-100" src="<%= blogImageSource2 %>" alt="<%=blogImageSource2%>"
                            style="max-width: 510px; max-height: 340px;">
                            <div class="blog-date">
                                <h6 class="font-weight-bold mb-n1"><%= dayFormat.format(blog2.getCreatedAt())%></h6>
                                <small class="text-white text-uppercase"><%= monthFormat.format(blog2.getCreatedAt()) %></small>
                            </div>
                        </div>
                        <div class="bg-white p-4">
                            <div class="d-flex mb-2">
                                <a class="text-primary text-uppercase text-decoration-none" href="">Tours & Travel</a>
                            </div>
                            <a class="h5 m-0 text-decoration-none" href="viewblog?blogId=<%=blog2.getBlogId()%>"><%= blog2.getTitle() %></a>
                        </div>
                    </div>
                </div>


                <div class="col-lg-4 col-md-6 mb-4 pb-2">
                    <div class="blog-item">
                        <div class="position-relative">
                            <img class="img-fluid w-100" src="<%= blogImageSource3 %>" alt="<%=blogImageSource3%>"
                            style="max-width: 510px; max-height: 340px;">
                            <div class="blog-date">
                                <h6 class="font-weight-bold mb-n1"><%= dayFormat.format(blog3.getCreatedAt())%></h6>
                                <small class="text-white text-uppercase"><%= monthFormat.format(blog3.getCreatedAt()) %></small>
                            </div>
                        </div>
                        <div class="bg-white p-4">
                            <div class="d-flex mb-2">
                                <a class="text-primary text-uppercase text-decoration-none" href="">Tours & Travel</a>
                            </div>
                            <a class="h5 m-0 text-decoration-none" href="viewblog?blogId=<%=blog3.getBlogId()%>"><%= blog3.getTitle() %></a>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
    <!-- Blog End -->

    <% } %>

    <!-- About Start -->

    <!-- About End -->


    <!-- Feature Start -->

    <!-- Feature End -->


    <!-- Destination Start -->

    <!-- Destination Start -->


    <!-- Service Start -->

    <!-- Service End -->


    <!-- Packages Start -->

    <!-- Packages End -->


    <!-- Registration Start -->
    	<jsp:include page="snippets/registration.jsp" />
    <!-- Registration End -->


    <!-- Team Start -->

    <!-- Team End -->


    <!-- Testimonial Start -->
    <div class="container-fluid py-5">
        <div class="container py-5">
            <div class="text-center mb-3 pb-3">
                <h6 class="text-primary text-uppercase" style="letter-spacing: 5px;">Testimonial</h6>
                <h1>What Say Our Clients</h1>
            </div>
            <div class="owl-carousel testimonial-carousel">
                <div class="text-center pb-4">
                    <img class="img-fluid mx-auto" src="img/testimonial-1.jpg" style="width: 100px; height: 100px;" >
                    <div class="testimonial-text bg-white p-4 mt-n5">
                        <p class="mt-5">Dolor et eos labore, stet justo sed est sed. Diam sed sed dolor stet amet eirmod eos labore diam
                        </p>
                        <h5 class="text-truncate">Client Name</h5>
                        <span>Profession</span>
                    </div>
                </div>
                <div class="text-center">
                    <img class="img-fluid mx-auto" src="img/testimonial-2.jpg" style="width: 100px; height: 100px;" >
                    <div class="testimonial-text bg-white p-4 mt-n5">
                        <p class="mt-5">Dolor et eos labore, stet justo sed est sed. Diam sed sed dolor stet amet eirmod eos labore diam
                        </p>
                        <h5 class="text-truncate">Client Name</h5>
                        <span>Profession</span>
                    </div>
                </div>
                <div class="text-center">
                    <img class="img-fluid mx-auto" src="img/testimonial-3.jpg" style="width: 100px; height: 100px;" >
                    <div class="testimonial-text bg-white p-4 mt-n5">
                        <p class="mt-5">Dolor et eos labore, stet justo sed est sed. Diam sed sed dolor stet amet eirmod eos labore diam
                        </p>
                        <h5 class="text-truncate">Client Name</h5>
                        <span>Profession</span>
                    </div>
                </div>
                <div class="text-center">
                    <img class="img-fluid mx-auto" src="img/testimonial-4.jpg" style="width: 100px; height: 100px;" >
                    <div class="testimonial-text bg-white p-4 mt-n5">
                        <p class="mt-5">Dolor et eos labore, stet justo sed est sed. Diam sed sed dolor stet amet eirmod eos labore diam
                        </p>
                        <h5 class="text-truncate">Client Name</h5>
                        <span>Profession</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Testimonial End -->



    <!-- Footer Start -->
    	<jsp:include page="snippets/footer.jsp" />
    <!-- Footer End -->


    <!-- Back to Top -->
    <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="fa fa-angle-double-up"></i></a>


    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.bundle.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="lib/tempusdominus/js/moment.min.js"></script>
    <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Contact Javascript File -->
    <script src="mail/jqBootstrapValidation.min.js"></script>
    <script src="mail/contact.js"></script>

    <!-- Template Javascript -->
    <script src="js/main.js"></script>
</body>
</html>