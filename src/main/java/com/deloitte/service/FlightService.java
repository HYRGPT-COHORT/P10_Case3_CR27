package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Flight;

public interface FlightService {
	List<Flight> searchFlights(String source, String destination, String journeyDate);
	void addFlight(Flight flight);
	
    boolean flightNumberExists(String flightNumber);
    
    List<Flight> getAllFlights();
    
    void deleteFlight(Long flightId);
   
    
	
}
