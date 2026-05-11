package com.cognizant.AdventureAtlas.user.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cognizant.AdventureAtlas.user.entity.User;
import com.cognizant.AdventureAtlas.user.service.UserService;


@Controller
public class UpdateProfileController {
	private UserService userService;
	
	@Autowired
	public UpdateProfileController(UserService userService) {
		this.userService = userService;
	}
	
	@GetMapping("/updatename")
	public String getUpdateName(){
		System.out.println("i am in get mapping in updateName controller");
		return "updateName.jsp";				
	}

	@PostMapping("/updatename")
	public String updateNameProcess(@RequestParam("userName") String userName , HttpSession session, HttpServletRequest request) {
		System.out.println("i am in post mapping in updateName controller");
		
	    User user = (User) session.getAttribute("USEROBJECT");

	    boolean updateStatus = userService.updateName(userName, user.getUserId());
 
	    if (updateStatus) {
	    	user.setName(userName);
	    	
	    	session.setAttribute("USEROBJECT", user);
	    	request.setAttribute("NAMEUPDATESTATUS", "yes");
	    	
	        
	    } else {
	    	request.setAttribute("NAMEUPDATESTATUS", "no");
	    } 
	    
	    return "profile.jsp";
	    	    
	}
	
	
	
	@GetMapping("/updateemail")
	public String getUpdateEmail() {
		System.out.println("i am in get mapping in updateEmail controller");
		return "updateEmail.jsp";
	}

	@PostMapping("/updateemail")
	public String updateEmailProcess(@RequestParam("userEmail") String userEmail, HttpSession session, HttpServletRequest request) {
		System.out.println("i am in post mapping in profile controller");
		
	    User user = (User) session.getAttribute("USEROBJECT");

	    boolean updateStatus = userService.updateEmail(userEmail, user.getUserId());
 
	    if (updateStatus) {
	    	user.setEmail(userEmail);
	    	
	    	session.setAttribute("USEROBJECT", user);
	    	request.setAttribute("EMAILUPDATESTATUS", "yes");
	        
	    } else {
	    	request.setAttribute("EMAILDATESTATUS", "no");
	    } 
	    
	    return "profile.jsp";
	    
	}
	
	
	
	@GetMapping("/updatepassword")
	public String getUpdatePassword(){
		System.out.println("i am in get mapping in updatePassword controller");
		return "updatePassword.jsp";				
	}

	@PostMapping("/updatepassword")
	public String updatePasswordProcess(@RequestParam("newPassword") String newPassword , HttpSession session, HttpServletRequest request) {
		System.out.println("i am in post mapping in updatePassword controller");
		
	    User user = (User) session.getAttribute("USEROBJECT");

	    boolean updateStatus = userService.updatePassword(user.getUserId(), newPassword);
 
	    if (updateStatus) {
	    	user.setPassword(newPassword);
	    	
	    	session.setAttribute("USEROBJECT", user);
	    	request.setAttribute("PASSWORDUPDATESTATUS", "yes");
	    		        
	    } else {
	    	request.setAttribute("PASSWORDUPDATESTATUS", "no");
	    } 
	    
	    return "profile.jsp";
	    	    
	}
	
}
