package com.deloitte.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Flight;
import com.deloitte.model.User;
import com.deloitte.service.FlightService;

@Controller
public class FlightController {

    @Autowired
    private FlightService flightService;

    @PostMapping("/searchFlights")
    public String searchFlights(
            @RequestParam("source") String source,
            @RequestParam("destination") String destination,
            @RequestParam("journeyDate") String journeyDate,
            HttpSession session,
            Model model) {
    
        // calling my service layer
    	
        List<Flight> flights = flightService.searchFlights(source, destination,journeyDate);
        
        // send data to JSP
        model.addAttribute("flights", flights);
        model.addAttribute("journeyDate", journeyDate);

        // return results page
        return "flightResults";
    }
    
    @GetMapping("/viewFlightsAdmin")
    public String viewFlightsAdmin(HttpSession session, Model model) {
    	User user=(User)session.getAttribute("loggedInUser");
    	if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
    		return "redirect:/login";
    	}
    	List<Flight> flights=flightService.getAllFlights();
    	model.addAttribute("flights",flights);
    	return "admin/viewFlights";
    }
    
    @PostMapping("/deleteFlight")
    public String deleteFlight(@RequestParam Long flightId,Model model) {

    	try {
        flightService.deleteFlight(flightId);
        model.addAttribute("successMessage","Flight deleted Successfully");
    	}
    	catch(RuntimeException e) {
    		
    		model.addAttribute("errorMessage",e.getMessage());
    	}
    	List<Flight> flights=flightService.getAllFlights();
    	model.addAttribute("flights",flights);
    	

        return "admin/viewFlights";
    }
}