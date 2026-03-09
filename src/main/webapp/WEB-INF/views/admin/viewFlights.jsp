<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <title>View Flights</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      --dark-1:#0b1220;
      --dark-2:#111827;
      --blue:#007CB0;
      --green:#43B02A;

      --text:#111827;
      --muted:#6b7280;
      --border:rgba(15, 23, 42, 0.10);
    }

    body{
      min-height:100vh;
      background:
        radial-gradient(1200px 520px at 10% -10%, rgba(0,124,176,0.16), transparent 55%),
        radial-gradient(900px 460px at 90% 0%, rgba(67,176,42,0.12), transparent 60%),
        #f6f8fb;
      color: var(--text);
    }

    .navbar{
      background: linear-gradient(90deg, var(--dark-1), var(--dark-2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }

    .btn{
      border-radius: 12px;
      font-weight: 800;
    }

    .page-wrap{
      padding: 26px 0 52px;
    }

    .hero{
      border: 1px solid var(--border);
      border-radius: 18px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
      padding: 18px 18px 14px;
      margin-bottom: 14px;
      position: relative;
      overflow: hidden;
    }

    .hero::before{
      content:"";
      position:absolute;
      inset:0;
      background:
        radial-gradient(800px 240px at 15% 0%, rgba(0,124,176,0.10), transparent 60%),
        radial-gradient(700px 240px at 85% 0%, rgba(67,176,42,0.10), transparent 60%);
      pointer-events:none;
    }
    .hero > *{ position: relative; }

    .page-title{
      font-weight: 900;
      letter-spacing: .2px;
      margin: 0;
    }
    .page-subtitle{
      margin-top: 8px;
      color: var(--muted);
    }

    .card-shell{
      border: 1px solid var(--border);
      border-radius: 18px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
      overflow: hidden;
      position: relative;
    }

    .card-shell::before{
      content:"";
      position:absolute;
      left:0; top:0;
      width:100%;
      height:5px;
      background: linear-gradient(90deg, var(--blue), var(--green));
      opacity:.95;
    }

    .table-wrap{
      padding: 18px 18px 16px;
    }

    .table{
      margin: 0;
    }

    .table thead.table-dark th{
      background: linear-gradient(90deg, var(--dark-1), var(--dark-2));
      border-color: rgba(255,255,255,0.08);
      white-space: nowrap;
      vertical-align: middle;
    }

    .table tbody td{
      vertical-align: middle;
      border-color: rgba(17,24,39,0.08);
      white-space: nowrap;
    }

    .table-striped>tbody>tr:nth-of-type(odd)>*{
      background-color: rgba(2, 6, 23, 0.02);
    }

    .table tbody tr:hover > *{
      background-color: rgba(0,124,176,0.05);
    }

    .btn-danger{
      border-radius: 12px;
      font-weight: 900;
      box-shadow: 0 12px 24px rgba(218,41,28,0.16);
    }

    @media (max-width: 992px){
      .table tbody td{ white-space: normal; }
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="adminDashboard">SkyWay Airlines - Admin</a>
      <a href="adminDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container mt-4">

      <div class="hero">
        <div class="d-flex align-items-start justify-content-between flex-wrap gap-2">
          <div>
            <h3 class="page-title">All Flights</h3>
            <div class="page-subtitle">Review schedules, capacity, and pricing.</div>
          </div>
        </div>
      </div>
      
      <p stype="color :red;"> ${errorMessage} </p>
      <p stype="color :green;"> ${successMessage} </p>
      

      <div class="card-shell">
				<!-- SUCCESS MESSAGE -->
				<c:if test="${successMessage}">
					<div class="alert alert-success m-3">${successMessage}</div>
				</c:if>

				<!-- ERROR MESSAGE -->
				<c:if test="${errorMessage}">
					<div class="alert alert-danger m-3">${errorMessage}</div>
				</c:if>
				<div class="table-responsive table-wrap">
          <table class="table table-striped mt-0">
            <thead class="table-dark">
              <tr>
                <th>Flight Number</th>
                <th>Source</th>
                <th>Destination</th>
                <th>Departure</th>
                <th>Arrival</th>
                <th>Capacity</th>
                <th>Price</th>
                <th>Delete</th>
              </tr>
            </thead>

            <tbody>
              <c:forEach var="f" items="${flights}">
                <tr>
                  <td>${f.flightNumber}</td>
                  <td>${f.source}</td>
                  <td>${f.destination}</td>
                  <td>${f.departureTime}</td>
                  <td>${f.arrivalTime}</td>
                  <td>${f.capacity}</td>
                  <td>₹${f.pricePerSeat}</td>
                  <td>
                    <form action="deleteFlight" method="post">
                      <input type="hidden" name="flightId" value="${f.flightId}">
                      <button class="btn btn-danger btn-sm w-100">Delete</button>
                    </form>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>

    </div>
  </div>
</body>
</html>


<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

<title>View Flights</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<nav class="navbar navbar-dark bg-dark">

		<div class="container">

			<a class="navbar-brand fw-bold" href="adminDashboard"> SkyWay
				Airlines - Admin </a> <a href="adminDashboard"
				class="btn btn-outline-light btn-sm"> Dashboard </a>

		</div>

	</nav>

	<div class="container mt-5">

		<h3>All Flights</h3>

		<table class="table table-striped mt-4">

			<thead class="table-dark">

				<tr>

					<th>Flight Number</th>
					<th>Source</th>
					<th>Destination</th>
					<th>Departure</th>
					<th>Arrival</th>
					<th>Capacity</th>
					<th>Price</th>
					<th>Delete</th>

				</tr>

			</thead>

			<tbody>

				<c:forEach var="f" items="${flights}">

					<tr>

						<td>${f.flightNumber}</td>

						<td>${f.source}</td>

						<td>${f.destination}</td>

						<td>${f.departureTime}</td>

						<td>${f.arrivalTime}</td>

						<td>${f.capacity}</td>

						<td>₹${f.pricePerSeat}</td>
						<td>

							<form action="deleteFlight" method="post">

								<input type="hidden" name="flightId" value="${f.flightId}">

								<button class="btn btn-danger btn-sm">Delete</button>

							</form>

						</td>


					</tr>

				</c:forEach>

			</tbody>

		</table>

	</div>

</body>

</html> --%>