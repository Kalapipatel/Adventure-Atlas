package com.cognizant.AdventureAtlas.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class HomePageController {
	
	@GetMapping({"/", "/home"})
	public String getHomePage() {
		System.out.println("i am in get mothod home controller");
		return "home.jsp";
	}
	
	@PostMapping({"/", "/home"})
	public String getHomePage2() {
		System.out.println("i am in post method in home controller");
		return "home.jsp";
	}
}