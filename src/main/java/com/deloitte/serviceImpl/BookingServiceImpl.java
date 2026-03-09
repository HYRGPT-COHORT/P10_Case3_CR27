package com.deloitte.serviceImpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.BookingDao;
import com.deloitte.dao.FlightDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.model.Booking;
import com.deloitte.service.BookingService;

@Service
public class BookingServiceImpl implements BookingService {

	@Autowired
	private BookingDao bookingDao;
	
	@Autowired
	private FlightDao flightDao;

	@Autowired
	private TicketDao ticketDao;

	@Override
	public void confirmBooking(Long flightId, Long userId, String journeyDate, int passengerCount,
			String[] passengerNames, int[] ages, String[] genders) {
		// TODO Auto-generated method stub
		
;		double pricePerSeat = flightDao.getPriceByFlightId(flightId);
		int capacity=flightDao.getCapacityByFlightId(flightId);
		int bookedSeats=ticketDao.countBookedSeats(flightId, journeyDate);
		if(bookedSeats + passengerCount > capacity){
	        throw new RuntimeException("No enough seats available");
	    }

		
		double totalPrice = passengerCount * pricePerSeat;

		// create booking
		long bookingId = bookingDao.createBooking(flightId, userId, journeyDate, passengerCount, totalPrice);

	    // generate tickets
	    for(int i = 0; i < passengerCount; i++) {

	        String seatNo = "S" + (bookedSeats + i + 1);

			ticketDao.createTicket(passengerNames[i], genders[i], ages[i], journeyDate, seatNo, bookingId);
		}

	}

	@Override
	public List<Booking> getBookingsByUserId(Long userId) {
		 return bookingDao.findBookingsByUserId(userId);
	
	}

	@Override
	public void cancelBooking(Long bookingId) {
		// TODO Auto-generated method stub
		 bookingDao.cancelBooking(bookingId);

		    ticketDao.cancelTicketsByBookingId(bookingId);
		
	}

}
