package com.cognizant.AdventureAtlas.user.controller;

import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cognizant.AdventureAtlas.user.entity.User;
import com.cognizant.AdventureAtlas.user.service.UserService;


@Controller
@RequestMapping("/signup")
public class SignUpProcessController {
	
	private UserService userService;

	@Autowired
	public SignUpProcessController(UserService userService) {
		this.userService = userService;
	}
	
	@GetMapping
	public String getSignUpForm(){
		System.out.println("i am in doGet in signUp");
		return "signupForm.jsp";
	}

	@PostMapping
	public String performSignUpOperation(@RequestParam("email") String emailId, @RequestParam("name") String name, @RequestParam("dob") String dateOfBirth, @RequestParam("password") String password, HttpServletRequest request ){
		System.out.println("i am in dopost in signUp");
		User user = new User();
		user.setEmail(emailId);
		user.setName(name);
		user.setDob(dateOfBirth);
		user.setPassword(password);
		
		boolean signUpStatus = userService.signUpUser(user);
		if(signUpStatus) {
			System.out.println("i am in if in dopost in signUp");
			request.setAttribute("SIGNUPSTATUS", "yes");
			
		} else {
			request.setAttribute("SIGNUPSTATUS", "no");
		}
			
		return "signInPage.jsp";
	}

}
