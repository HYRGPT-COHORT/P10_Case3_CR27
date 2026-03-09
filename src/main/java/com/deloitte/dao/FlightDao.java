package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Flight;

public interface FlightDao {
	List<Flight> searchFlights(String source,String destination);
	
	double getPriceByFlightId(Long flightId);
	
	int getCapacityByFlightId(Long flightId);
	
	void addFlight(Flight flight);
	
	boolean existsByFlightNumber(String flightNumber);
	
	List<Flight> getAllFlights();
	
	void deleteFlight(long flightId);
	
	boolean hasBookings(long flightId );

}
