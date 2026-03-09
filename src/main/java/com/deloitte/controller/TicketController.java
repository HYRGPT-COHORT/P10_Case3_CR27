package com.deloitte.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.TicketDto;
import com.deloitte.model.User;
import com.deloitte.service.TicketService;

@Controller
public class TicketController {
	@Autowired
	TicketService ticketService;

	@GetMapping("/viewTicket")
	public String viewTicket(@RequestParam Long bookingId, Model model, HttpSession session) {

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {
			return "redirect:/login";
		}

		List<TicketDto> tickets = ticketService.getTicketByBookingId(bookingId);

		model.addAttribute("tickets", tickets);

		return "user/ticketDetails";
	}

	@GetMapping("/myTickets")
	public String myTickets(Model model, HttpSession session) {

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {
			return "redirect:/login";
		}

		Long userId = user.getUserId();

		List<TicketDto> tickets = ticketService.getTicketByUserId(userId);

		model.addAttribute("tickets", tickets);

		return "user/myTickets";
	}


}
