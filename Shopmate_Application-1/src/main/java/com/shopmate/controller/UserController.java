package com.shopmate.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.shopmate.model.User;
import com.shopmate.service.UserService;

import jakarta.servlet.http.HttpSession;



@Controller
public class UserController {

	@Autowired
	UserService userService;
	
	@PostMapping("/verify-login")
	public String verifyLogin(@ModelAttribute User user, Model model, HttpSession session )
	{
		User dbUser = userService.verifyLogin(user);
		if (dbUser != null) { // userExist -->
			model.addAttribute("msg",  " Login successful !!!!! ");
			session.setAttribute("userId", dbUser.getId());

			if (dbUser.getUsername().equalsIgnoreCase("ADMIN"))
				session.setAttribute("role", "ADMIN");
			else
				session.setAttribute("role", "USER");
			return "home";
		}
		model.addAttribute("msg", user.getUsername() + " >> Login Failed !!!!! ");
		return "login";	}
	
	@PostMapping("/add-user")
	public String addUser(@ModelAttribute User user, Model model) {
	   
	    boolean isUserAdded = userService.addUser(user);
	    
	    if(isUserAdded==true)
	    {
	    	model.addAttribute("msg"," Registration Successfull..");
	    	return "login";
	    }
	    
	    return "register";
	}
	
	@GetMapping("/users")
	public String getMethodName(Model model) {
		List<User> usersList = userService.getAllUsers();
		model.addAttribute("usersList", usersList);
		return "allUsersDetails";
	}
	
	@GetMapping("/single-user") // get from header
	public String getLoggedInUser(Model model, HttpSession session) {
		int id = (int) session.getAttribute("userId"); // loggedInUser ??
		User user = userService.getUser(id);
		model.addAttribute("user", user);
		return "singleUserDetails";
	}
	
	@PostMapping("/update-req/{id}")
	public String updateReqUser(@PathVariable int id, Model model) {
		User user = userService.getUser(id);
		model.addAttribute("user", user);
		// sending old data to new update[Edit]
		return "updateUserProfile";
	}
	
	@PostMapping("/delete-req/{id}")
	public String deleteReqUser(@PathVariable int id, Model model) {

		User user = userService.getUser(id);   // fetch first

	    if (user == null) {
	        model.addAttribute("errorMsg", "User not found or already deleted!");
	        return "home";
	    }

	    boolean isDeleted = userService.deleteUser(id);

	    if (isDeleted) {
	        model.addAttribute("successMsg", user.getUsername()+ " >> User deleted successfully!");
	        return "home";
	    } else {
	        model.addAttribute("errorMsg", user.getUsername() + " >> User not found or delete failed!");
	    }

	    return "home";
	}


	@PostMapping("/update-user")
	public String updateUser(@ModelAttribute User user, Model model) {
		boolean isUpdated = userService.updateUser(user);
		if (isUpdated) {
			model.addAttribute("msg", user.getUsername() + " >> updates successful !!!!! ");
			return "home";
		}
		model.addAttribute("msg", user.getUsername() + " >> updates failed !!!!! ");
		return "updateUserProfile";
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session, Model model) {
		if (session != null) {
			session.invalidate();
		}
		model.addAttribute("msg", "You have been logged out successfully.");
		return "login";
	}


}
