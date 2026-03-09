package com.deloitte.serviceImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.TicketDao;
import com.deloitte.dto.TicketDto;
import com.deloitte.service.TicketService;
@Service
public class TicketServiceImpl implements TicketService{
	@Autowired
	TicketDao ticketDao;

	@Override
	public List<TicketDto> getTicketByBookingId(Long bookingId) {
		// TODO Auto-generated method stub
		
		return ticketDao.findTicketsByBookingId(bookingId);
	}

	@Override
	public List<TicketDto> getTicketByUserId(long userId) {
		// TODO Auto-generated method stub
		return ticketDao.findTicketByUserId(userId);
	}

	

}
