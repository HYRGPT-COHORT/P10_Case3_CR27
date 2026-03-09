package com.deloitte.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import com.deloitte.model.User;

@ControllerAdvice
public class GlobalExceptionHandler {
	
	@ExceptionHandler(EmailAlreadyExistsException.class)
	public String handleEmilalreadyExistsException(EmailAlreadyExistsException ex, Model model) {
		model.addAttribute("errorMessage",ex.getMessage());
		model.addAttribute("user",new User());
		if(ex.getSource().equals("register")) {
			return "register";
		}
		return "register";
		
	}
	
	@ExceptionHandler(InvalidRouteException.class)
	public String handleInvalidRouteException(
	        InvalidRouteException ex,
	        Model model) {

	    model.addAttribute("errorMessage", ex.getMessage());
	    model.addAttribute("today", java.time.LocalDate.now());

	    return "home";
	}
	
	@ExceptionHandler(InvalidJourneyDateException.class)
	public String handleInvalidJourneyDateexception(InvalidJourneyDateException ex, Model model) {
		model.addAttribute("errorMessage",ex.getMessage());
		model.addAttribute("today",java.time.LocalDate.now());
		
		return "home";
		
	}
	
	@ExceptionHandler(RuntimeException.class)
	public String handleRuntimeException(RuntimeException ex, Model model) {

	    model.addAttribute("errorMessage", ex.getMessage());
	    model.addAttribute("today", java.time.LocalDate.now());

	    return "home";
	}
	
	
	


}
