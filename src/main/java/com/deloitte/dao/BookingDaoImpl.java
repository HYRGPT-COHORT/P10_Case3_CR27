package com.deloitte.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.BookingRowMapper;
import com.deloitte.model.Booking;

@Repository
public class BookingDaoImpl implements BookingDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public Long createBooking(Long flightId, Long userId, String journeyDate, int seats, double totalPrice) {
		// TODO Auto-generated method stub
		String sql = "INSERT INTO booking (booking_date, journey_date, seats, total_price, status, flight_id, user_id) "
				+ "VALUES (CURDATE(), ?, ?, ?, 'CONFIRMED', ?, ?)";

		// container to store generated primary key(interface)
		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(connection -> {

			PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

			ps.setString(1, journeyDate);
			ps.setInt(2, seats);
			ps.setDouble(3, totalPrice);
			ps.setLong(4, flightId);
			ps.setLong(5, userId);

			return ps;

		}, keyHolder);

		return keyHolder.getKey().longValue();

	}

	@Override
	public List<Booking> findBookingsByUserId(Long userId) {
		// TODO Auto-generated method stub
		String sql = "SELECT b.booking_id, b.journey_date,b.seats,  b.total_price, b.status,f.flight_number, f.source, f.destination FROM booking b JOIN flight f ON b.flight_id = f.flight_id WHERE b.user_id = ? ORDER BY b.booking_date DESC ";

		return jdbcTemplate.query(sql, new BookingRowMapper(), userId);
	}

	@Override
	public void cancelBooking(long bookingId) {
		// TODO Auto-generated method stub
		 String sql = "UPDATE booking SET status='CANCELLED' WHERE booking_id=?";

		    jdbcTemplate.update(sql, bookingId);
		
	}

}
