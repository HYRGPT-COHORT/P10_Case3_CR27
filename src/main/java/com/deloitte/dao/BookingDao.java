package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Booking;

public interface BookingDao {
	
	  Long createBooking(Long flightId,Long userId, String journeyDate,int seats,double totalPrice);
	  List<Booking> findBookingsByUserId(Long userId);
	  void cancelBooking(long bookingId);


}
