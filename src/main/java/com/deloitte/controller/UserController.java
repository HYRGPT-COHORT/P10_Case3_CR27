package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Controller
public class UserController {

	@Autowired
	private UserService userService;

	// open login page
	@GetMapping("/login")
	public String showLoginPage(Model model) {
		model.addAttribute("user",new User());
		return "login";
	}

	// open register page
	@GetMapping("/register")
	public String showRegisterPage(Model model) {
		//obj binding with fields
		model.addAttribute("user",new User());
		return "register";
	}

	@PostMapping("/register")
	public String registerUser(@Valid @ModelAttribute("user") User user,BindingResult result, Model model) {
		
		if(result.hasErrors()) {
			return "register";
		}

		userService.registerUser(user);
		
		model.addAttribute("successMessage", "Account created successfully. Please login.");
		// user obj for login 
		 model.addAttribute("user",new User());	
		
		return "login";

	}

	// handle login
	@PostMapping("/login")
	public String loginUser(@Valid @ModelAttribute("user") User user,BindingResult result, HttpSession session,
			Model model) {

		User tuser = userService.loginUser(user.getEmail(), user.getPassword());
		if (tuser == null) {
			model.addAttribute("error", "Invalid email or password");
			return "login";
		}

		session.setAttribute("loggedInUser", tuser);

		String returnUrl = (String) session.getAttribute("returnUrl");
		if (returnUrl != null && !returnUrl.isBlank()) {
			session.removeAttribute("returnUrl"); 
			//only allow internal redirects
			if (returnUrl.startsWith("/"))
				return "redirect:" + returnUrl;
		}

		if ("ADMIN".equalsIgnoreCase(tuser.getRole()))
			return "admin/adminDashboard";
		return "user/userDashboard";
	}

	@GetMapping("/userDashboard")
	public String showDashboard( HttpSession session) {
		User user=(User)session.getAttribute("loggedInUser");
		if(user == null)
			return "redirect:/login";
		return "user/userDashboard";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/home";
	}

}