package com.deloitte.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dto.TicketDto;
import com.deloitte.mapper.FlightRowMapper;
import com.deloitte.mapper.TicketDtoRowMapper;
import com.deloitte.model.Flight;

@Repository
public class TicketDaoImpl implements TicketDao {
	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public void createTicket(String passengerName, String gender, int age, String journeyDate, String seatNo,
			Long bookingId) {
		// TODO Auto-generated method stub
		String sql = "INSERT INTO ticket (passenger_name, gender, age, journey_date, seat_no, booking_id, status) "
				+ "VALUES (?, ?, ?, ?, ?, ?, 'CONFIRMED')";

		jdbcTemplate.update(sql, passengerName, gender, age, journeyDate, seatNo, bookingId);

	}

	@Override
	public int countBookedSeats(Long flightId, String journeyDate) {
		// TODO Auto-generated method stub
		String sql = " SELECT COUNT(*)FROM ticket t JOIN booking b ON t.booking_id = b.booking_id WHERE b.flight_id = ? AND b.journey_date = ? AND t.status = 'CONFIRMED'";

		return jdbcTemplate.queryForObject(sql, Integer.class, flightId, journeyDate);

	}

	@Override
	public List<TicketDto> findTicketsByBookingId(long bookingId) {
		// TODO Auto-generated method stub

		String sql = " SELECT t.pnr_no, t.passenger_name,t.age,t.seat_no,f.flight_number,f.source,f.destination,b.journey_date,t.status FROM ticket t JOIN booking b ON t.booking_id = b.booking_id JOIN flight f ON b.flight_id = f.flight_id WHERE t.booking_id = ?";

		return jdbcTemplate.query(sql, new TicketDtoRowMapper(), bookingId);

	}

	@Override
	public List<TicketDto> findTicketByUserId(long userId) {
		String sql = "SELECT t.pnr_no, t.passenger_name,t.age, t.seat_no, t.status, f.flight_number,f.source, f.destination, b.journey_date AS journey_date FROM ticket t JOIN booking b ON t.booking_id = b.booking_id JOIN flight  f ON b.flight_id  = f.flight_id  WHERE b.user_id = ? ORDER BY b.journey_date DESC, t.pnr_no DESC ";

		return jdbcTemplate.query(sql, new TicketDtoRowMapper(), userId);
	}

	@Override
	public void cancelTicketsByBookingId(Long bookingId) {
		// TODO Auto-generated method stub
		String sql = "UPDATE ticket SET status='CANCELLED' WHERE booking_id=?";

		jdbcTemplate.update(sql, bookingId);

	}

}
