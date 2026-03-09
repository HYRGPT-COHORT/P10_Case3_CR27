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
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.deloitte.model.Flight;
import com.deloitte.model.User;
import com.deloitte.service.FlightService;

@Controller
public class AdminController {

	@Autowired
	private FlightService flightService;

	@GetMapping("/adminDashboard")
	public String adminDashboard(HttpSession session) {
		User user = (User) session.getAttribute("loggedInUser");
		if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
			return "redirect:/login";
		}
		return "admin/adminDashboard";
	}
	

	@GetMapping("/addFlight")
	public String showAddFlightForm(Model model) {
		if (!model.containsAttribute("flight")) {
			model.addAttribute("flight", new Flight());
		}
		return "admin/addFlight";
	}
	

	// Handle Add Flight submit (POST)
	@PostMapping("/addFlight")
	public String addFlight(@Valid @ModelAttribute("flight") Flight flight, BindingResult result,RedirectAttributes redirectAttributes, Model model) {

		// Validation or binding errors.... return same jsp
		if (result.hasErrors()) {
			model.addAttribute("errorMessage", "Please fix the highlighted fields.");
			return "admin/addFlight";
		}

		// Business rule: unique flight number
		boolean exists = flightService.flightNumberExists(flight.getFlightNumber());
		if (exists) {
			model.addAttribute("errorMessage", "Flight number already exists.");
			return "admin/addFlight";
		}

		try {
			flightService.addFlight(flight);
			redirectAttributes.addFlashAttribute("successMessage", "Flight added successfully!");
			return "redirect:/addFlight";
		} catch (RuntimeException e) {
			model.addAttribute("errorMessage", e.getMessage());
			return "admin/addFlight";
		}
	}
}
