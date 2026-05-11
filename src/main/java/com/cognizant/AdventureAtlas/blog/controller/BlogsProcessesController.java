package com.cognizant.AdventureAtlas.blog.controller;


import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.cognizant.AdventureAtlas.admin.controller.BlogManagementController;
import com.cognizant.AdventureAtlas.blog.entity.Blog;
import com.cognizant.AdventureAtlas.blog.service.BlogService;
import com.cognizant.AdventureAtlas.user.entity.User;


@Controller
public class BlogsProcessesController {

	@Autowired
	private BlogService blogService;

	private static final int BLOGS_PER_PAGE = 5;
	public static List<Blog> blogList = null;

	// Define the upload directory path (Consider making this configurable later)
	private static final String UPLOAD_DIR = "C:/softwares/apache-tomcat-9.0.102/apache-tomcat-9.0.102/blog_uploaded_image/";
	// This will be part of the URL to access the image
	private static final String IMAGE_CONTEXT_PATH = "/blog_uploaded_image/";

	@PostConstruct
	public void setupList() {
		blogList = blogService.selectAllBlogs();

	}

	@GetMapping("/createblog")
	public String getCreateBlogFrom() {
		System.out.println("i am in doGet in getCreateBlogFrom");
		return "createBlog.jsp";
	}

	@PostMapping("/createblog")
	public String createBlogProcess(@RequestParam("title") String blogTitle, @RequestParam("content") String blogContent,
									@RequestParam(name = "imageFile", required = false) MultipartFile imageFile,
									HttpSession session, HttpServletRequest request) {

		System.out.println("i am in dopost in getCreateBlogFrom");

		if(session.getAttribute("BLOGS") == null) {
			session.setAttribute("BLOGS", blogList);
		}

		User user = (User) session.getAttribute("USEROBJECT");
		if (user == null) {
			return "redirect:/signin";
		}
		int user_id = user.getUserId();
		String username = user.getName();

		Blog blog = new Blog();
		blog.setTitle(blogTitle);
		blog.setContent(blogContent);
		blog.setUserId(user_id);
		blog.setUserName(username);


		// --- Image Upload Logic ---
		String imageUrlForDb = null;
		if (imageFile != null && !imageFile.isEmpty()) {
			try {
				String originalFileName = StringUtils.cleanPath(imageFile.getOriginalFilename());
				// Generate a unique file name to prevent overwrites
				String fileExtension = "";
				int lastDotIndex = originalFileName.lastIndexOf(".");
				if (lastDotIndex > 0) {
					fileExtension = originalFileName.substring(lastDotIndex);
				}
				String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

				// Create the upload directory if it doesn't exist
				File uploadDirFile = new File(UPLOAD_DIR);
				if (!uploadDirFile.exists()) {
					uploadDirFile.mkdirs(); // Create parent directories if needed
				}

				Path targetLocation = Paths.get(UPLOAD_DIR + uniqueFileName);
				Files.copy(imageFile.getInputStream(), targetLocation, StandardCopyOption.REPLACE_EXISTING);

				// Store the relative path or a URL that can be used to access the image
				// For now, storing a path that we'll combine with a base URL when displaying
				imageUrlForDb = IMAGE_CONTEXT_PATH + uniqueFileName; // e.g., /blog_uploaded_image/generated-uuid.jpg
				blog.setImageUrl(imageUrlForDb);

				System.out.println("File uploaded successfully: " + uniqueFileName);

			} catch (IOException ex) {
				System.err.println("Could not store file: " + ex.getMessage());
				request.setAttribute("BLOGCREATIONSTATUS", "no_image_error");
				// Optionally, add a more specific error message
				request.setAttribute("BLOGCREATIONMESSAGE", "Error uploading image: " + ex.getMessage());
				return "createBlog.jsp"; // Stay on the form and show an error
			}
		}
		// --- End of Image Upload Logic ---

		boolean createBlogStatus = blogService.insertBlog(blog);

		Blog newBlog = blogService.selectRecentBlog();

		boolean insertIntoRequestBlogStatus = blogService.insertIntoRequestBlog(newBlog);


		if(insertIntoRequestBlogStatus) {
			System.out.println("recored fetch from blog and inserted into blog_request");
			BlogManagementController.blogRequestList.add(newBlog);
			session.setAttribute("BLOGREQUESTS", BlogManagementController.blogRequestList);

			System.out.println("new blog is added to blog request list and that list is set in session");
		}


		blog.setBlogId(newBlog.getBlogId());
		blog.setCreatedAt(newBlog.getCreatedAt());
		blog.setUpdatedAt(newBlog.getUpdatedAt());

		if(createBlogStatus) {
			request.setAttribute("BLOGCREATIONSTATUS", "yes");
		} else {
			System.err.println("Blog creation failed.");
			request.setAttribute("BLOGCREATIONSTATUS", "no");
		}

		return "createBlog.jsp";
	}

	@GetMapping("/allblogs")
	public String getAllBlogs(
			@RequestParam(value = "page", defaultValue = "1") int page,
			Model model, HttpSession session) {

		System.out.println("i am in get mapping in getAllBlogs method in viewBlog controller");
		System.out.println("Fetching all blogs for page: " + page);

		if (page < 1) {
			page = 1;
		}

		int totalBlogs = blogService.getTotalBlogCount();
		int totalPages = (int) Math.ceil((double) totalBlogs / BLOGS_PER_PAGE);

		if (page > totalPages && totalBlogs > 0) { // if page is too high but blogs exist
			page = totalPages;
		} else if (page > 1 && totalBlogs == 0) { // if page > 1 and no blogs exist
			page = 1;
		}

//        int offset = (page - 1) * BLOGS_PER_PAGE;

		model.addAttribute("currentPage", page);
		model.addAttribute("totalPages", totalPages);
		model.addAttribute("totalBlogs", totalBlogs);
		model.addAttribute("blogsPerPage", BLOGS_PER_PAGE);

		if(session.getAttribute("BLOGS") == null) {
			session.setAttribute("BLOGS", blogList);
		}

		if(session.getAttribute("BLOGREQUESTS") == null) {
			session.setAttribute("BLOGREQUESTS", BlogManagementController.blogRequestList);
		}

		System.out.println("Total Blogs: " + totalBlogs + ", Total Pages: " + totalPages + ", Current Page: " + page);
		System.out.println("Displaying maximum of 5 blogs for this page.");

		return "viewAllBlogs.jsp";
	}

	@GetMapping("/myblogs")
	public String getUserBlogs(HttpSession session) {
		System.out.println("i am in get mapping in getUserBlogs method in viewABlog controller");

		if(session.getAttribute("BLOGS") == null) {
			session.setAttribute("BLOGS", blogList);
		}

		return "myBlogs.jsp";
	}

	@GetMapping("/viewblog")
	public String viewBlog(@RequestParam("blogId") int blogId, HttpSession session, Model model) {

		// 1. Retrieve the master list of blogs from the session.
		@SuppressWarnings("unchecked")
		List<Blog> allBlogs = (List<Blog>) session.getAttribute("BLOGS");

		// Safety check if the session expired or the list is not there
		if (allBlogs == null || allBlogs.isEmpty()) {
			// Redirect to a page that can handle this, like the homepage or an error page.
			return "redirect:/home";
		}

		// 2. Find the specific blog from the list using the blogId.
		// We use Java Streams for a clean, modern approach.
		Optional<Blog> foundBlog = allBlogs.stream()
				.filter(blog -> blog.getBlogId() == blogId)
				.findFirst();

		// 3. Check if a blog was found and pass it to the view.
		if (foundBlog.isPresent()) {
			// Add the found blog object to the model with the key "blog"
			model.addAttribute("blog", foundBlog.get());
			return "detailedBlog.jsp";
		} else {
			return "redirect:/viewAllBlogs?error=notFound";
		}
	}
}
