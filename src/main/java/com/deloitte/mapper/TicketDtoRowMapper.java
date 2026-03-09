package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.dto.TicketDto;

public class TicketDtoRowMapper implements RowMapper<TicketDto>{

	@Override
	public TicketDto mapRow(ResultSet rs, int rowNum) throws SQLException {
		// TODO Auto-generated method stub
		TicketDto dto=new TicketDto();
		dto.setPnrNo(rs.getLong("pnr_no"));
		dto.setPassengerName(rs.getString("passenger_name"));
		dto.setAge(rs.getInt("age"));
		dto.setSeatNo(rs.getString("seat_no"));
		dto.setStatus(rs.getString("status"));

		dto.setFlightNumber(rs.getString("flight_number"));
		dto.setSource(rs.getString("source"));
		dto.setDestination(rs.getString("destination"));
		dto.setJourneyDate(rs.getDate("journey_date").toLocalDate());
		
		return dto;
	}

}
