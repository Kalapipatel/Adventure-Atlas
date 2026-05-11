<%@page import="java.util.HashSet"%>
<%@page import="com.cognizant.AdventureAtlas.blog.entity.Blog"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Random"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Detailed Blog</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">

    <link href="css/detailedBlogSheet.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">

    <%
	Blog detailedBlog = (Blog) request.getAttribute("blog");
	String blogImageSource = "img/carousel-2.jpg"; // Default image
	String blogImageUrl = detailedBlog.getImageUrl();

	if (blogImageUrl != null && !blogImageUrl.trim().isEmpty()) {
		blogImageSource = request.getContextPath() + detailedBlog.getImageUrl();
	}
	List<Blog> blogList = (List<Blog>) session.getAttribute("BLOGS");
    %>
</head>

<body class="bg-gray-50">

	<!--
    <header class="bg-white shadow-md sticky top-0 z-50">
        <div class="bg-gray-100 py-1 px-4 md:px-10">
            <div class="flex justify-between text-xs text-gray-600">
                <span>kalapivadariya03@gmail.com | +91 9429775285</span>
                <div class="flex space-x-3">
                    <a href="#" class="hover:text-green-700"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="hover:text-green-700"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="hover:text-green-700"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" class="hover:text-green-700"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="hover:text-green-700"><i class="fab fa-youtube"></i></a>
                </div>
            </div>
        </div>
        <nav class="container mx-auto px-4 md:px-6 py-3 flex justify-between items-center">
            <a href="home" class="text-3xl font-bold text-gray-800 tracking-wider">TRAVELER</a>
            <div class="hidden md:flex items-center space-x-6">
                <a href="home" class="nav-link">Home</a>
                <a href="#" class="nav-link">About</a>
                <a href="#" class="nav-link">Contact</a>
                <a href="allblogs" class="nav-link active">Blog</a>
                <a href="#" class="nav-link">Profile</a>
                <a href="#" class="nav-link">Logout</a>
            </div>
            <div class="md:hidden">
                </div>
        </nav>
    </header>
     -->

     <!-- Topbar Start -->
    	<jsp:include page="snippets/topbar.jsp" />
    <!-- Topbar End -->


    <!-- Navbar Start -->
    	<jsp:include page="snippets/navbar.jsp" />
    <!-- Navbar End -->



    <div class="fixed top-24 left-4 z-[1001] text-white bg-green-700 w-12 h-12 rounded-full flex items-center justify-center text-xl menu-btn" onclick="toggleSidebar()">
        <i class="fas fa-bars"></i>
    </div>

    <div class="sidebar">
        <div class="p-6">
            <div class="flex justify-between items-center mb-8">
                <h2 class="text-2xl font-bold text-white">Travel Stories</h2>
                <i class="fas fa-times text-xl text-white cursor-pointer" onclick="toggleSidebar()"></i>
            </div>
            <div class="space-y-6">
                <% if (blogList != null && !blogList.isEmpty()) {
                    Random random = new Random();
                    HashSet<Integer> usedIndexes = new HashSet<>();
                    for (int i = 0; i < 10 && i < blogList.size(); i++) {
                        int randomNumber;
                        do {
                            randomNumber = random.nextInt(blogList.size());
                        } while (usedIndexes.contains(randomNumber));
                        usedIndexes.add(randomNumber);

                        Blog blog = blogList.get(randomNumber);
                %>
                <a href="viewblog?blogId=<%=blog.getBlogId()%>" class="sidebar-blog">
                    <h3 class="font-bold"><%=blog.getTitle()%></h3>
                </a>
                <% } } %>
            </div>
        </div>
    </div>
    <div class="overlay" onclick="toggleSidebar()"></div>


    <div class="container mx-auto px-4 py-12 max-w-7xl">
        <div class="text-sm text-gray-500 mb-2">#Blog - <%=detailedBlog.getBlogId()%></div>
        <h1 class="text-4xl md:text-6xl font-bold mb-6 text-gray-800"><%=detailedBlog.getTitle()%></h1>

        <div class="flex items-center mb-8">
            <img src="https://source.unsplash.com/random/100x100/?portrait,traveler" alt="Author" class="w-12 h-12 rounded-full object-cover mr-4">
            <div>
                <p class="font-semibold text-gray-700"><%=detailedBlog.getUserName()%></p>
                <p class="text-gray-500 text-sm">Published on <%=new java.text.SimpleDateFormat("MMMM dd, yyyy").format(detailedBlog.getCreatedAt())%></p>
            </div>
        </div>

        <div class="blog-layout">
            <div class="blog-content">
                 <div class="rounded-xl overflow-hidden shadow-lg mb-8">
                    <img src="<%=blogImageSource%>" alt="Blog Main Image" class="blog-image">
                </div>
                <%= detailedBlog.getContent() %>
            </div>

            <div class="w-full md:w-1/3 space-y-8 sticky top-28 h-fit">
                <div class="widget-card">
                    <h3 class="widget-title">Highlights</h3>
                    <div class="space-y-4">
                        <p><strong><i class="fas fa-map-marker-alt text-green-600 mr-2"></i>Location:</strong> Southwestern coast of the Bukit Peninsula, Bali.</p>
                        <p><strong><i class="fas fa-hiking text-green-600 mr-2"></i>Activity:</strong> A 20-minute steep hike down to a pristine, secluded beach.</p>
                         <p><strong><i class="fas fa-water text-green-600 mr-2"></i>Perfect for:</strong> Experienced surfers and adventurers seeking solitude.</p>
                    </div>
                </div>

                <div class="widget-card">
                    <h3 class="widget-title">About the Author</h3>
                    <p class="mb-4 text-gray-600">Sarah Johnson is a travel writer and photographer who has explored over 50 countries, specializing in off-the-beaten-path destinations.</p>
                    <div class="flex space-x-4">
                        <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="social-icon"><i class="fab fa-globe"></i></a>
                    </div>
                </div>
            </div>
        </div>

        <div class="mt-24">
            <h2 class="text-3xl font-bold mb-8 text-gray-800">Continue Your Journey</h2>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                 <% if (blogList != null && !blogList.isEmpty()) {
                    Random random = new Random();
                    HashSet<Integer> usedIndexes = new HashSet<>();
                    for (int i = 0; i < 3 && i < blogList.size(); i++) {
                        int randomNumber;
                        do {
                            randomNumber = random.nextInt(blogList.size());
                        } while (usedIndexes.contains(randomNumber));
                        usedIndexes.add(randomNumber);

                        Blog blog = blogList.get(randomNumber);
                        String cardImage = blog.getImageUrl() != null && !blog.getImageUrl().trim().isEmpty() ? request.getContextPath() + blog.getImageUrl() : "https://source.unsplash.com/random/600x400/?travel," + i;
                %>
                <div class="related-blog-card">
                    <div class="relative">
                        <img src="<%=cardImage%>" alt="<%=blog.getTitle()%>" class="w-full h-48 object-cover rounded-t-lg">
                        <div class="date-badge">
                            <span class="day"><%=new java.text.SimpleDateFormat("dd").format(blog.getCreatedAt())%></span>
                            <span class="month"><%=new java.text.SimpleDateFormat("MMM").format(blog.getCreatedAt())%></span>
                        </div>
                    </div>
                    <div class="p-5">
                        <p class="text-sm font-semibold text-green-700 mb-1">Tours & Travel</p>
                        <h3 class="text-lg font-bold mb-3 h-14 overflow-hidden"><%=blog.getTitle()%></h3>
                        <a href="viewblog?blogId=<%=blog.getBlogId()%>" class="font-bold text-green-700 hover:underline">Read More →</a>
                    </div>
                </div>
                 <% } } %>
            </div>
        </div>
        </div>
    <footer class="bg-gray-800 text-white mt-16">
        <div class="container mx-auto px-6 py-10">
            <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
                <div>
                    <h3 class="text-xl font-bold mb-4">TRAVELER</h3>
                    <p class="text-gray-400">Let's Discover The World Together. Your ultimate guide to unforgettable journeys.</p>
                </div>
                <div>
                    <h4 class="font-bold mb-4">Quick Links</h4>
                    <ul>
                        <li class="mb-2"><a href="#" class="hover:text-green-400">About Us</a></li>
                        <li class="mb-2"><a href="#" class="hover:text-green-400">Destinations</a></li>
                        <li class="mb-2"><a href="#" class="hover:text-green-400">Latest Blog</a></li>
                        <li class="mb-2"><a href="#" class="hover:text-green-400">Contact Us</a></li>
                    </ul>
                </div>
                <div>
                     <h4 class="font-bold mb-4">Contact</h4>
                     <p class="text-gray-400 mb-2"><i class="fa fa-map-marker-alt mr-2"></i>Hyderabad, India</p>
                     <p class="text-gray-400 mb-2"><i class="fa fa-phone-alt mr-2"></i>+91 9429775285</p>
                     <p class="text-gray-400"><i class="fa fa-envelope mr-2"></i>kalapivadariya03@gmail.com</p>
                </div>
                <div>
                    <h4 class="font-bold mb-4">Follow Us</h4>
                     <div class="flex space-x-4">
                        <a href="#" class="social-icon-footer"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="social-icon-footer"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="social-icon-footer"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-icon-footer"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
            </div>
            <div class="border-t border-gray-700 mt-8 pt-6 text-center text-gray-500">
                <p>&copy; <%= new java.util.Date().getYear() + 1900 %> TRAVELER. All Rights Reserved.</p>
            </div>
        </div>
    </footer>
    <script>
        function toggleSidebar() {
            document.querySelector('.sidebar').classList.toggle('active');
            document.querySelector('.overlay').classList.toggle('active');
        }
    </script>
</body>
</html>