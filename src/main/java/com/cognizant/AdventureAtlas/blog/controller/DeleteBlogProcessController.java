package com.cognizant.AdventureAtlas.blog.controller;

import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cognizant.AdventureAtlas.blog.entity.Blog;
import com.cognizant.AdventureAtlas.blog.service.BlogService;

@Controller
@RequestMapping("/deleteblogs")
public class DeleteBlogProcessController {
	private BlogService blogService;
	
	@Autowired
	public DeleteBlogProcessController(BlogService blogService) {
		this.blogService = blogService;
	}
	
	@GetMapping
	public String getcheckbox() {
		return "deleteBlogs.jsp";
	}
	
	@PostMapping
	public String performBulkDeleteOperation(@RequestParam(value = "blogIds", required = false) List<Integer> blogIdsToDelete, HttpSession session) {
		if(blogIdsToDelete != null && !blogIdsToDelete.isEmpty()) {
			
			boolean allDeleted = blogService.deleteBlogsByBlogId(blogIdsToDelete);
			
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
		
		return "myBlogs.jsp";
		
	}
}
