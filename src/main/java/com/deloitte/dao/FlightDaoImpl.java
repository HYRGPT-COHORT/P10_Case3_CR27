package com.deloitte.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.FlightRowMapper;
import com.deloitte.model.Flight;

@Repository
public class FlightDaoImpl implements FlightDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public List<Flight> searchFlights(String source, String destination) {
		String sql = "SELECT * FROM flight WHERE source=? AND destination=?";
		return jdbcTemplate.query(sql, new FlightRowMapper(), source, destination);

	}

	@Override
	public int getCapacityByFlightId(Long flightId) {
		// TODO Auto-generated method stub
		String sql = "select capacity from flight where flight_id=?";
		return jdbcTemplate.queryForObject(sql, Integer.class, flightId);

	}

	@Override
	public double getPriceByFlightId(Long flightId) {
		// TODO Auto-generated method stub
		String sql = "select price_per_seat from flight Where flight_id=?";
		return jdbcTemplate.queryForObject(sql, Double.class, flightId);
	}

	@Override
	public void addFlight(Flight flight) {
		// TODO Auto-generated method stub
		String sql = "INSERT INTO flight (flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat) VALUES (?, ?, ?, ?, ?, ?, ?)";

		jdbcTemplate.update(sql, flight.getFlightNumber(), flight.getSource(), flight.getDestination(),flight.getDepartureTime(),
				       flight.getArrivalTime(), flight.getCapacity(), flight.getPricePerSeat());

	}

	@Override
	public boolean existsByFlightNumber(String flightNumber) {
		// TODO Auto-generated method stub
		String sql="select count(*) from flight where flight_number=?";
		Integer count=jdbcTemplate.queryForObject(sql, Integer.class,flightNumber);
		return count !=null && count>0;
		
	}
	
	@Override
	public List<Flight> getAllFlights() {
		// TODO Auto-generated method stub
		String sql="select * from flight";
		return jdbcTemplate.query(sql, new FlightRowMapper());
	
	}

	@Override
	public void deleteFlight(long flightId) {
		// TODO Auto-generated method stub
		
		String sql="delete from flight where flight_id=?";
		jdbcTemplate.update(sql,flightId);
		
	}

	@Override
	public boolean hasBookings(long flightId) {
		// TODO Auto-generated method stub
		
		// to check if the flight can be deleted..if there r bookings..cant delete.
		String sql="SELECT COUNT(*) FROM booking where flight_id=?";
		Integer count=jdbcTemplate.queryForObject(sql,  Integer.class,flightId);
		return count!=null && count>0;
	}

	

}
