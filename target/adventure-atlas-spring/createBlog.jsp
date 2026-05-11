<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Blog</title>

<!-- Favicon -->
<link href="img/favicon.ico" rel="icon">

<!-- Google Web Fonts -->
<link rel="preconnect" href="https://fonts.gstatic.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"	rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">

<link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
<link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

<link href="css/style.css" rel="stylesheet">
<link href="css/blogPages.css" rel="stylesheet">

</head>
<body>
	<!-- Topbar Start -->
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
	<!-- Topbar End -->


	<!-- Navbar Start -->
	<jsp:include page="navbar.jsp" />
	<!-- Navbar End -->


	<!-- input from starts -->
	<div class="container py-5">
		<div class="row justify-content-center">
			<div class="col-lg-8">
				<div class="card shadow-lg">
					<div class="card-body p-4">
						<h2 class="text-center mb-4">Create New Blog Post</h2>

						<form action="createblog" method="post" enctype="multipart/form-data">

							<div class="form-group">
								<label for="title">Blog Title:</label> <input type="text"
									class="form-control" name="title"
									placeholder="Enter your Blog title" required>
							</div>

							<div class="form-group">
								<label for="content">Blog Content:</label>
								<textarea class="form-control" name="content" placeholder="Write your blog content here..." rows="6" required></textarea>
							</div>
							
							<div class="form-group">
                            	<label for="imageFile">Blog Image (Optional):</label>
                            	<input type="file" class="form-control-file" id="imageFile" name="imageFile" accept="image/png, image/jpeg, image/gif">
                        	</div>

							<button type="submit" class="btn btn-primary btn-block">Publish
								Post</button>
						</form>

						<div class="mt-4 text-center">
							<a href="home" class="btn btn-secondary">Go Back</a>
						</div>


					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- input from ends -->

</body>
</html>