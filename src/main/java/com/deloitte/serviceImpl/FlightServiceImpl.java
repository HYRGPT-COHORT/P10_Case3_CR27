package com.deloitte.serviceImpl;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.exception.InvalidJourneyDateException;
import com.deloitte.exception.InvalidRouteException;
import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Service
public class FlightServiceImpl implements FlightService {

	@Autowired
	private FlightDao flightDao;

	@Override
	public List<Flight> searchFlights(String source, String destination, String journeyDate) {
		
		source = source == null ? "" : source.trim();
		destination = destination == null ? "" : destination.trim();
		journeyDate = journeyDate == null ? "" : journeyDate.trim();
		
		//empty fields check
		if (source.isEmpty() || destination.isEmpty() || journeyDate.isEmpty())
		{

			throw new RuntimeException("All fields are required to search flights.");
		}
		//global exception handling
		if (source.equalsIgnoreCase(destination)) 
		{
			throw new InvalidRouteException("Source and destination cannot be the same city", "search");
		}

		
		LocalDate dateSelectedByUser = LocalDate.parse(journeyDate);
		
		if (dateSelectedByUser.isBefore(LocalDate.now()))
		{
			throw new InvalidJourneyDateException("Journey date is Invalid, Choose a date that's not in the past");
		}
		return flightDao.searchFlights(source, destination);

	}

	@Override
	public void addFlight(Flight flight) {
		if (flightDao.existsByFlightNumber(flight.getFlightNumber())) {
			throw new RuntimeException("Flight number already exists");
		}
		
		LocalTime departure=LocalTime.parse(flight.getDepartureTime());
		LocalTime arrival=LocalTime.parse(flight.getArrivalTime());
		if(!arrival.isAfter(departure)) {
			throw new RuntimeException("Arrival time must be after departure time");
		}
		flightDao.addFlight(flight);
	}

	@Override
	public boolean flightNumberExists(String flightNumber) {
		if (flightNumber == null)
			return false;
		String normalized = flightNumber.trim();
		if (normalized.isEmpty())
			return false;

		return flightDao.existsByFlightNumber(normalized);
		
	}

	@Override
	public List<Flight> getAllFlights() {
		// TODO Auto-generated method stub
		return flightDao.getAllFlights();

	}

	@Override
	public void deleteFlight(Long flightId) {
		// TODO Auto-generated method stub
		if (flightDao.hasBookings(flightId)) {
			throw new RuntimeException("Bookings Exists, Cannot Delete flights!!! ");
		}
		flightDao.deleteFlight(flightId);

	}

}