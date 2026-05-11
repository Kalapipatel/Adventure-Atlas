package com.cognizant.AdventureAtlas.admin.controller;

import java.util.List;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cognizant.AdventureAtlas.admin.service.AdminService;
import com.cognizant.AdventureAtlas.user.entity.User;

@Controller
public class UserManagementController {
	private AdminService adminService;
	List<User> userList = null;
	
	@Autowired
	public UserManagementController(AdminService adminService) {
		this.adminService = adminService;
	}
	
	@PostConstruct
	public void setupList() {
		userList = adminService.selectAllUser();
	}
	
	@GetMapping("/admin/viewallusers")
	public String getViewAllUsers(HttpSession session) {
		System.out.println("i am in get mapping in getViewAllUsers method in UserManagement controller");
		
		if (session.getAttribute("USERLIST") == null) {
			session.setAttribute("USERLIST", userList);
			System.out.println("User list is added in the session in getViewAllUsers function");
		}
		
		return "/admin/viewAllUsers.jsp";
	}
	
	@GetMapping("/admin/deleteUsers")
	public String getDeleteUsers(HttpSession session) {
		System.out.println("i am in get mapping in getDeleteUsers method in UserManagement controller");
		
		if (session.getAttribute("USERLIST") == null) {
			session.setAttribute("USERLIST", userList);
			System.out.println("User list is added in the session in getDeleteUsers function");
		}
		
		return "/admin/deleteUsers.jsp";
	}
	
	@PostMapping("/admin/deleteUsers")
	public String performBulkDeleteOperation(@RequestParam(value = "userIds", required = false) List<Integer> userIdsToDelete, HttpSession session) {
		if(userIdsToDelete != null && !userIdsToDelete.isEmpty()) {
			
			System.out.println("i am in post mapping in performBulkDeleteOperation method in UserManagement controller");
			
			boolean allDeleted = adminService.deleteUsersByUserId(userIdsToDelete);
			
			if(allDeleted) {
				List<User> userList = (List<User>) session.getAttribute("USERLIST");
				
				if (userList != null) {
					// Remove the deleted employees from the session list
										
					userList.removeIf(user -> userIdsToDelete.contains(user.getUserId() ));
					session.setAttribute("USERLIST", userList);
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
		
		return "/admin/viewAllUsers.jsp";
		
	}
			
}
