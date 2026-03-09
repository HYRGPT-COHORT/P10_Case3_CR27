package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Booking;

public class BookingRowMapper implements RowMapper<Booking> {

	@Override
	public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
		// TODO Auto-generated method stub
		 Booking booking = new Booking();

	        booking.setBookingId(rs.getLong("booking_id"));
	        booking.setJourneyDate(rs.getDate("journey_date").toLocalDate());
	        booking.setSeats(rs.getInt("seats"));
	        booking.setTotalPrice(rs.getDouble("total_price"));
	        booking.setStatus(rs.getString("status"));
	        booking.setFlightNumber(rs.getString("flight_number"));
	        booking.setSource(rs.getString("source"));
	        booking.setDestination(rs.getString("destination"));

	        return booking;
		
	}
	

}
