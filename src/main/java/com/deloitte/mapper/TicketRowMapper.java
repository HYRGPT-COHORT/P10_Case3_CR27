package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Ticket;

public class TicketRowMapper implements RowMapper<Ticket>{

	@Override
	public Ticket mapRow(ResultSet rs, int rowNum) throws SQLException {
		// TODO Auto-generated method stub
		
		Ticket ticket = new Ticket();

        ticket.setPnrNo(rs.getLong("pnr_no"));
        ticket.setPassengerName(rs.getString("passenger_name"));
        ticket.setGender(rs.getString("gender"));
        ticket.setAge(rs.getInt("age"));
        ticket.setSeatNo(rs.getString("seat_no"));
        ticket.setStatus(rs.getString("status"));
       

        return ticket;
	}

}
