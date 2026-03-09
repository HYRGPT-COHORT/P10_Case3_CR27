<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Flight Reservation System</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

  <style>
    html, body { height: 100%; }
    body { margin: 0; min-height: 100vh; }
    footer { margin: 0; }
  </style>
</head>

<body class="d-flex flex-column min-vh-100">

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>

      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item">
            <a class="nav-link" href="home">Home</a>
          </li>

          <c:choose>
            <c:when test="${empty sessionScope.loggedInUser}">
              <li class="nav-item">
                <a class="nav-link" href="login">Login</a>
              </li>

              <li class="nav-item">
                <a class="nav-link" href="register">Sign Up</a>
              </li>
            </c:when>

            <c:otherwise>
              <li class="nav-item">
                <a class="nav-link" href="userDashboard">Dashboard</a>
              </li>

              <li class="nav-item">
                <a class="nav-link" href="logout">Logout</a>
              </li>
            </c:otherwise>
          </c:choose>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Main (pushes footer to bottom on tall screens) -->
  <main class="flex-grow-1">

    <!-- Hero Section -->
    <section class="bg-primary text-white text-center py-5">
      <div class="container">
        <h1 class="display-4 fw-bold">Fly Smart. Fly Easy.</h1>
        <p class="lead">Book flights to your favorite destinations in seconds.</p>
      </div>
    </section>

    <!-- Search Section -->
    <section class="container my-5">
      <div class="card shadow-lg p-4">
        <h4 class="mb-4 text-center">Search Flights</h4>

        <c:if test="${not empty errorMessage}">
          <div class="alert alert-danger text-center">${errorMessage}</div>
        </c:if>

        <form action="searchFlights" method="post">
          <div class="row">
            <div class="col-md-4 mb-3">
              <label>Source</label>
              <input type="text" name="source" class="form-control" placeholder="Enter Source" />
            </div>

            <div class="col-md-4 mb-3">
              <label>Destination</label>
              <input type="text" name="destination" class="form-control" placeholder="Enter Destination" />
            </div>

            <div class="col-md-4 mb-3">
              <label>Journey Date</label>
              <input type="date" name="journeyDate" class="form-control" min="${today}"/>
            </div>
          </div>

          <div class="text-center">
            <button type="submit" class="btn btn-primary px-5">Search</button>
          </div>
        </form>
      </div>
    </section>

  </main>

  <!-- Footer -->
  <footer class="bg-dark text-white text-center mt-auto m-0 py-3">
    © 2026 Flight Reservation System
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Flight Reservation System</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container">

			<a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse justify-content-end"
				id="navbarNav">
				<ul class="navbar-nav">

					<li class="nav-item"><a class="nav-link" href="home">Home</a>
					</li>

					<c:choose>

						<c:when test="${empty sessionScope.loggedInUser}">
							<li class="nav-item"><a class="nav-link" href="login">Login</a>
							</li>

							<li class="nav-item"><a class="nav-link" href="register">Sign
									Up</a></li>
						</c:when>

						<c:otherwise>

							<li class="nav-item"><a class="nav-link"
								href="userDashboard">Dashboard</a></li>

							<li class="nav-item"><a class="nav-link" href="logout">Logout</a>
							</li>

						</c:otherwise>

					</c:choose>

				</ul>

				

			</div>
		</div>
	</nav>

	<!-- Hero Section -->
	<section class="bg-primary text-white text-center py-5">
		<div class="container">

			<h1 class="display-4 fw-bold">Fly Smart. Fly Easy.</h1>
			<p class="lead">Book flights to your favorite destinations in
				seconds.</p>

		</div>
	</section>

	<!-- Search Section -->
	<section class="container my-5">

		<div class="card shadow-lg p-4">

			<h4 class="mb-4 text-center">Search Flights</h4>

			<c:if test="${not empty errorMessage}">
				<div class="alert alert-danger text-center">${errorMessage}</div>
			</c:if>


			<form action="searchFlights" method="post">

				<div class="row">

					<div class="col-md-4 mb-3">
						<label>Source</label> <input type="text" name="source"
							class="form-control" placeholder="Enter Source">
					</div>

					<div class="col-md-4 mb-3">
						<label>Destination</label> <input type="text" name="destination"
							class="form-control" placeholder="Enter Destination">
					</div>

					<div class="col-md-4 mb-3">
						<label>Journey Date</label> <input type="date" name="journeyDate"
							class="form-control">
					</div>

				</div>

				<div class="text-center">
					<button type="submit" class="btn btn-primary px-5">Search</button>
				</div>

			</form>

		</div>

	</section>

	<!-- Footer -->
	<footer class="bg-dark text-white text-center py-3"> © 2026
		Flight Reservation System </footer>

</body>
</html> --%>