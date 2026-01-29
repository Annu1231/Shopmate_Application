package com.shopmate.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {

	@GetMapping("/adminDashboard")
	public String adminDashboard(HttpSession session) {

	    String role = (String) session.getAttribute("role");

	    if (!"ADMIN".equals(role)) {
	        return "redirect:/access-denied";
	    }

	    return "adminDashboard";
	}

}
