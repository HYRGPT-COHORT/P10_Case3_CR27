package com.deloitte.controller;

import java.time.LocalDate;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Booking;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;

@Controller
public class BookingController {
	@Autowired
	private BookingService bookingService;

	private User getLoggedInUser(HttpSession session) {
		return (User) session.getAttribute("loggedInUser");
	}

	@GetMapping("/bookFlight")
	public String showBookingForm(@RequestParam("flightId") Long flightId,
			@RequestParam("journeyDate") String journeyDate, HttpSession session, Model model) {
		User user = getLoggedInUser(session);

		if (user == null) {
		
			session.setAttribute("returnUrl", "/bookFlight?flightId=" + flightId + "&journeyDate=" + journeyDate);
			return "redirect:/login";
		}

		model.addAttribute("flightId", flightId);
		model.addAttribute("journeyDate", journeyDate);

		return "user/bookingForm";
	}
	

	@PostMapping("/passengerDetails")
	public String passengerDetails(@RequestParam("passengerCount") int passengerCount,
			@RequestParam("flightId") Long flightId, @RequestParam("journeyDate") String journeyDate, Model model) {

		model.addAttribute("passengerCount", passengerCount);
		model.addAttribute("flightId", flightId);
		model.addAttribute("journeyDate", journeyDate);

		return "user/passengerDetails";
	}

	// Booking Confirmation
	
	@PostMapping("/confirmBooking")
	public String confirmBooking(@RequestParam Long flightId, @RequestParam String journeyDate,
			@RequestParam int passengerCount, @RequestParam("passengerName[]") String[] passengerNames,
			@RequestParam("age[]") int[] ages, @RequestParam("gender[]") String[] genders, HttpSession session) {

		User user = getLoggedInUser(session);
		if (user == null)
			return "redirect:/login";
		Long userId = user.getUserId();
		bookingService.confirmBooking(flightId, userId, journeyDate, passengerCount, passengerNames, ages, genders);

		return "user/bookingSuccess";
	}
	
	// Booking List

	@GetMapping("/myBookings")
	public String viewBookings(Model model, HttpSession session) {

		User user = getLoggedInUser(session);
		if (user == null) {
			return "redirect:/login";
		}
		Long userId = user.getUserId();

		List<Booking> bookings = bookingService.getBookingsByUserId(userId);
		
		LocalDate today = LocalDate.now();
		for (Booking b : bookings) {
			if (b.getJourneyDate() != null && b.getJourneyDate().isBefore(today)) {
				b.setTripTiming("COMPLETED");
			} else {
				b.setTripTiming("UPCOMING"); // includes today
			}
		}

		model.addAttribute("bookings", bookings);

		return "user/myBookings";
	}
	
	//Booking cancellation

	@PostMapping("/cancelBooking")
	public String cancelBooking(@RequestParam Long bookingId, HttpSession session) {

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null) {
			return "redirect:/login";
		}

		bookingService.cancelBooking(bookingId);

		return "redirect:/myBookings";
	}

}