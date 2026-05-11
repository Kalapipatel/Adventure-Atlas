package com.cognizant.AdventureAtlas.admin.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class AdminLoginController {

    @GetMapping("/admin")
    public String showAdminLoginPage() {
    	System.out.println("i am in get adminLoginController");
        return "/admin/admin_login.jsp"; 
    }

    @PostMapping("/admin/login")
    public String adminLogin(@RequestParam("username") String username,
                             @RequestParam("password") String password,
                             HttpServletRequest request, HttpSession session,
                             Model model) {

    	System.out.println("i am in post in adminLogin Controller");
    	ServletContext servletContext = request.getServletContext();
    	
    	String adminPassword = (String) servletContext.getInitParameter("adminPassword");
    	System.out.println("Password fetched from context-param:" + adminPassword);
    	
    	if(username.equals("admin") && password.equals(adminPassword) ) {
            session.setAttribute("isAdminLoggedIn", true);
    		
    		return "/admin/admin_dashboard.jsp";
    	}
    	
    	else {
    		model.addAttribute("error", "Invalid username or password.");
            System.out.println("Admin login failed for: " + username);
            return "/admin/admin_login.jsp";
    	}
    	
//    	return "/admin/admin_dashboard.jsp";
    }
    
    @GetMapping("/admin/dashboard")
    public String getAdminDashboard() {
    	System.out.println("I am in admin Dashboard");
    	
    	return "/admin/admin_dashboard.jsp";
    }

    
    @GetMapping("/admin/logout")
    public String adminLogout(HttpSession session) {
    	System.out.println("i am in get in adminLogout in adminLoginController");
    	
        session.invalidate(); // Invalidate the session
        return "redirect:/admin";
    }
}