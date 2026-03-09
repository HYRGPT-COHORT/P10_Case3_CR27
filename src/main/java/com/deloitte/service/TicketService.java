package com.deloitte.service;

import java.util.List;

import com.deloitte.dto.TicketDto;

public interface TicketService {
	List<TicketDto> getTicketByBookingId(Long BookingId);
	
	List<TicketDto>getTicketByUserId(long userId);
	

}
