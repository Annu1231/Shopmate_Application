package com.shopmate.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.HttpSession;

@Controller
public class ShopmateController {

	@GetMapping("/")
	public String getIndex() {
		return "index";
	}

	@GetMapping("/login")
	public String getLogin() {
		return "login";
	}

	@GetMapping("/home-page")
	public String getHomePage(HttpSession session, Model model) {
		if (session.getAttribute("userId") == null) {
			model.addAttribute("msg", "Please Login to access the home page");
			return "login";
		}
		return "home";
	}

	@GetMapping("/register")
	public String getRegister() {
		return "register";
	}

	@GetMapping("/about")
	public String getAbout() {
		return "about";
	}
}
