<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Results</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">

			<a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a> <a
				href="userDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>

		</div>
	</nav>

	<div class="container mt-5">

		<h3 class="mb-4">Available Flights</h3>

		<div class="card shadow">

			<div class="card-body">

				<table class="table table-striped">

					<thead class="table-dark">

						<tr>
							<th>Flight No</th>
							<th>Source</th>
							<th>Destination</th>
							<th>Departure</th>
							<th>Arrival</th>
							<th>Price</th>
							<th>Seats</th>
							
							<th>Action</th>
						</tr>

					</thead>

					<tbody>

						<c:choose>

							<c:when test="${not empty flights}">

								<c:forEach var="f" items="${flights}">

									<tr>
										<td>${f.flightNumber}</td>
										<td>${f.source}</td>
										<td>${f.destination}</td>
										<td>${f.departureTime}</td>
										<td>${f.arrivalTime}</td>
										<td>₹${f.pricePerSeat}</td>
										<td>${f.capacity}</td>
										

										<td>
										<a href="bookFlight?flightId=${f.flightId}&journeyDate=${journeyDate}"
											class="btn btn-primary btn-sm"> Book </a></td>

									</tr>

								</c:forEach>

							</c:when>

							<c:otherwise>

								<tr>
									<td colspan="8" class="text-center text-danger">No flights
										available for selected route</td>
								</tr>

							</c:otherwise>

						</c:choose>

					</tbody>

				</table>

			</div>

		</div>

	</div>

</body>
</html>