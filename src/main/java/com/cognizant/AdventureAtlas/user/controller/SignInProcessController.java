package com.cognizant.AdventureAtlas.user.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cognizant.AdventureAtlas.user.entity.User;
import com.cognizant.AdventureAtlas.user.service.UserService;



@Controller
@RequestMapping("/signin")
public class SignInProcessController{
	private UserService userService;
	
	@Autowired
	public SignInProcessController(UserService userService) {
		this.userService = userService;
	}
	
	@GetMapping
	public String getSignInPage() {
		System.out.println("i am in doGet in signIn");
		return "signInPage.jsp";
	}
	
	@PostMapping
	public String performSignInOperation(@RequestParam("email") String emailAddress, @RequestParam("password") String password, HttpSession session, HttpServletRequest request) {
		System.out.println("i am in dopost in signIn");
		
		User loginUser = new User();
		loginUser.setEmail(emailAddress);
		loginUser.setPassword(password);

		boolean signInStatus = userService.signInUser(loginUser);
		
		
		if(signInStatus) {
			System.out.println("i am in if stmt dopost in signIn");

			session.setAttribute("USEROBJECT", loginUser);
			
			request.setAttribute("SIGNINSTATUS", "yes");
			return "home";
		}
		 else {
			request.setAttribute("SIGNINSTATUS", "no");
			return "signInPage.jsp";
		}
		
			
	}

}
