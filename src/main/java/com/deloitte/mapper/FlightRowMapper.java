package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Flight;

// maps db resultset to java obj
public class FlightRowMapper implements RowMapper<Flight> {

	@Override
	public Flight mapRow(ResultSet rs, int rowNum) throws SQLException {

		Flight flight = new Flight();
		
		flight.setFlightId(rs.getLong("flight_id"));
		flight.setFlightNumber(rs.getString("flight_number"));
		flight.setSource(rs.getString("source"));
		flight.setDestination(rs.getString("destination"));
		flight.setDepartureTime(rs.getTime("departure_time").toString());
		flight.setArrivalTime(rs.getTime("arrival_time").toString());
		flight.setCapacity(rs.getInt("capacity"));
		flight.setPricePerSeat(rs.getDouble("price_per_seat"));

		return flight;

	}

}
