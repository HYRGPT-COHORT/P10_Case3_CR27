package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Booking;

public interface BookingService {
	void confirmBooking(Long flightId, Long userId, String journeyDate, int passengerCount, String[] passengerNames,
			int[] ages, String[] genders);
	List<Booking> getBookingsByUserId(Long userId);
	void cancelBooking(Long bookingId);


}
