package com.cognizant.AdventureAtlas.user.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/profile")
public class ProfileController {

	@GetMapping
	public String getProfile() {
		System.out.println("i am in get mapping in profile controller");
		return "profile.jsp";
	}

	@PostMapping
	public String retrunProfile() {
		System.out.println("i am in post mapping in profile controller");
		getProfile();
		
		return "";
	}
}
