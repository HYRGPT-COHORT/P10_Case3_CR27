package com.deloitte.model;

import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Positive;

public class Flight {

	private Long flightId;

	@NotBlank(message="flightNumber is required")
	private String flightNumber;

	@NotBlank(message="Source is required")
	private String source;

	public long getFlightId() {
		return flightId;
	}

	public void setFlightId(long flightId) {
		this.flightId = flightId;
	}

	@NotBlank(message="Destination is required")
	private String destination;

	@NotBlank(message="Departure time is required")
	private String departureTime;
//	@DateTimeFormat(pattern = "HH:mm")
//	private LocalTime departureTime;

	@NotBlank(message="Arrival time is required")
	private String arrivalTime;
	//@DateTimeFormat(pattern = "HH:mm")
	//private LocalTime arrivalTime;

	@Min(1)
	private int capacity;

	@Positive(message="price cannot be negative")
	private double pricePerSeat;

	public String getFlightNumber() {
		return flightNumber;
	}

	public void setFlightNumber(String flightNumber) {
		this.flightNumber = flightNumber;
	}

	public String getSource() {
		return source;
	}

	public void setSource(String source) {
		this.source = source;
	}

	public String getDestination() {
		return destination;
	}

	public void setDestination(String destination) {
		this.destination = destination;
	}

	public int getCapacity() {
		return capacity;
	}

	public String getDepartureTime() {
		return departureTime;
	}

	public void setDepartureTime(String departureTime) {
		this.departureTime = departureTime;
	}

	public String getArrivalTime() {
		return arrivalTime;
	}

	public void setArrivalTime(String arrivalTime) {
		this.arrivalTime = arrivalTime;
	}

	public void setCapacity(int capacity) {
		this.capacity = capacity;
	}

	public double getPricePerSeat() {
		return pricePerSeat;
	}

	public void setPricePerSeat(double pricePerSeat) {
		this.pricePerSeat = pricePerSeat;
	}
}
