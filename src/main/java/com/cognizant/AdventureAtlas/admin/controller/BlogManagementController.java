package com.cognizant.AdventureAtlas.admin.controller;

import java.util.Iterator;
import java.util.List;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.cognizant.AdventureAtlas.admin.service.AdminService;
import com.cognizant.AdventureAtlas.blog.controller.BlogsProcessesController;
import com.cognizant.AdventureAtlas.blog.entity.Blog;

@Controller
public class BlogManagementController {

	@Autowired
	private AdminService adminService;

	public static List<Blog> blogRequestList = null;

	@PostConstruct
	public void setupList() {
		blogRequestList = adminService.selectBlogRequests();
	}

	@GetMapping("/admin/deleteblogs")
	public String getdeleteBlogs(HttpSession session) {

		if(session.getAttribute("BLOGS") == null) {
			session.setAttribute("BLOGS", BlogsProcessesController.blogList);
			System.out.println("Blog list is set in session by getdeleteBlogs in BlogManagementController in admin");
		}

		return "deleteBlogs.jsp";
	}

	@PostMapping("/admin/deleteblogs")
	public String performBulkDeleteOperation(@RequestParam(value = "blogIds", required = false) List<Integer> blogIdsToDelete, HttpSession session) {
		if(blogIdsToDelete != null && !blogIdsToDelete.isEmpty()) {

			boolean allDeleted = adminService.deleteBlogsByBlogIds(blogIdsToDelete);

			if(allDeleted) {
				List<Blog> blogList = (List<Blog>) session.getAttribute("BLOGS");

				if (blogList != null) {
					// Remove the deleted employees from the session list

					blogList.removeIf(blog -> blogIdsToDelete.contains(blog.getBlogId() ));
					session.setAttribute("BLOGS", blogList);
				}

				System.out.println("selected entry is deleted");
			}
			else {
				System.out.println("no entries is deleted");
			}

		}
		else {
			System.out.println("No employees were selected for deletion");
		}

		return "/admin/admin_dashboard.jsp";

	}

	@GetMapping("/admin/blogRequests")
	public String getBlogRequestPage(HttpSession session) {

		if(session.getAttribute("BLOGREQUESTS") == null) {
			session.setAttribute("BLOGREQUESTS", blogRequestList);
		}

		return "/admin/blogRequests.jsp";
	}

	@GetMapping("/admin/handleBlogAction/{action}/{blogId}")
	public String handleBlogAction(
			@PathVariable("action") String action,
			@PathVariable("blogId") int blogId,
			HttpSession session,
			RedirectAttributes redirectAttributes) {

		List<Blog> blogRequestList = (List<Blog>) session.getAttribute("BLOGREQUESTS");

		// 1) remove record from blog_request table
		boolean removedFromBlogRequests = adminService.removeRecordFromBlogRequest(blogId);

		Blog removedBlog = null; // Initialize to null

		// 2) remove from blogRequest list
		if (blogRequestList != null) {
			Iterator<Blog> iterator = blogRequestList.iterator();
			while (iterator.hasNext()) {
				Blog blog = iterator.next();
				if (blog.getBlogId() == blogId ) {
					removedBlog = blog; // Store the blog object before removal
					iterator.remove();  // Safely remove it from the list
					break;              // Assuming unique ID, exit after finding and removing
				}
			}
			session.setAttribute("BLOGREQUESTS", blogRequestList); // Update session with the modified list
		}



		if (!removedFromBlogRequests) {
			redirectAttributes.addFlashAttribute("errorMessage", "Failed to process blog request for ID " + blogId + ".");
		}

		if ("approve".equalsIgnoreCase(action)) {

			System.out.println("Blog ID " + blogId + " approved.");

			// 3) add this record to main blog list
			List<Blog> mainBlogList = (List<Blog>) session.getAttribute("BLOGS");

			// add this record only if this blog not exist
			int removedBlogId = removedBlog.getBlogId();
			if (mainBlogList.stream().noneMatch(blog -> blog.getBlogId() == removedBlogId )) {
				mainBlogList.addFirst(removedBlog);
			}

			redirectAttributes.addFlashAttribute("successMessage", "Blog ID " + blogId + " approved successfully!");

		} else if ("reject".equalsIgnoreCase(action)) {
			System.out.println("Blog ID " + blogId + " rejected.");

			// 3) delete record from blog as well
			adminService.deleteBlogByBlogId(blogId);

			redirectAttributes.addFlashAttribute("infoMessage", "Blog ID " + blogId + " rejected.");
		} else {
			redirectAttributes.addFlashAttribute("errorMessage", "Invalid action: " + action);
			return "redirect:/admin/blogRequests";
		}


		return "redirect:/admin/blogRequests"; // Redirect back to the requests page
	}



}
