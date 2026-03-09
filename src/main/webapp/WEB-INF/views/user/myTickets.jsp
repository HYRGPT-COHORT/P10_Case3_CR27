<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Tickets</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      --dark-1:#0b1220;
      --dark-2:#111827;
      --blue:#007CB0;
      --blue-2:#00A9E0;
      --green:#43B02A;
      --amber:#ED8B00;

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

    .page-wrap{
      padding: 26px 0 52px;
    }

    .page-title{
      font-weight: 900;
      letter-spacing: .2px;
      margin: 0;
    }

    .page-subtitle{
      color: var(--muted);
      margin-top: 8px;
    }

    .btn{
      border-radius: 12px;
      font-weight: 800;
    }

    .card{
      border: 1px solid var(--border) !important;
      border-radius: 16px !important;
      background: rgba(255,255,255,0.92) !important;
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10) !important;
      overflow: hidden;
      position: relative;
    }

    .card::before{
      content:"";
      position:absolute;
      left:0; top:0;
      height: 5px;
      width: 100%;
      background: linear-gradient(90deg, var(--blue), var(--green), var(--blue-2));
      opacity: .95;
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

    .status-pill{
      display:inline-flex;
      align-items:center;
      gap:8px;
      padding: 4px 10px;
      border-radius: 999px;
      border: 1px solid rgba(17,24,39,0.10);
      background:#fff;
      font-weight: 900;
      font-size: .85rem;
      letter-spacing: .15px;
    }
    .dot{
      width:8px; height:8px;
      border-radius:50%;
      background: var(--muted);
      flex: 0 0 8px;
    }
    .status-confirmed .dot{ background: var(--green); }
    .status-cancelled .dot{ background: #DA291C; }
    .status-pending .dot{ background: var(--amber); }

    /* Better empty-state */
    .empty{
      color:#b91c1c !important;
      font-weight: 800;
      padding: 18px 8px !important;
    }

    /* Make wide tables usable on mobile */
    @media (max-width: 992px){
      .table tbody td{ white-space: normal; }
    }
  </style>
</head>

<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="userDashboard">SkyWay Airlines</a>
      <a href="userDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container mt-4">
      <div class="d-flex align-items-end justify-content-between flex-wrap gap-2 mb-3">
        <div>
          <h3 class="page-title">My Tickets</h3>
          <div class="page-subtitle">Your issued tickets and seat details</div>
        </div>
      </div>

      <div class="card shadow p-0">
        <div class="p-4 pb-0">
          <!-- optional top padding area kept inside card for a clean edge -->
        </div>

        <div class="table-responsive px-4 pb-4">
          <table class="table table-striped">
            <thead class="table-dark">
              <tr>
                <th>PNR</th>
                <th>Flight</th>
                <th>Route</th>
                <th>Journey Date</th>
                <th>Passenger Name</th>
                <th>Seat No</th>
                <th>Status</th>
              </tr>
            </thead>

            <tbody>
              <c:choose>
                <c:when test="${not empty tickets}">
                  <c:forEach var="t" items="${tickets}">
                    <tr>
                      <td>${t.pnrNo}</td>
                      <td>${t.flightNumber}</td>
                      <td>${t.source} → ${t.destination}</td>
                      <td>${t.journeyDate}</td>
                      <td>${t.passengerName}</td>
                      <td>${t.seatNo}</td>
                      <td>
                        <c:choose>
                          <c:when test="${t.status == 'CANCELLED'}">
                            <span class="status-pill status-cancelled"><span class="dot"></span>${t.status}</span>
                          </c:when>
                          <c:when test="${t.status == 'CONFIRMED'}">
                            <span class="status-pill status-confirmed"><span class="dot"></span>${t.status}</span>
                          </c:when>
                          <c:otherwise>
                            <span class="status-pill status-pending"><span class="dot"></span>${t.status}</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>

                <c:otherwise>
                  <tr>
                    <td colspan="7" class="text-center text-danger empty">You have no tickets yet</td>
                  </tr>
                </c:otherwise>
              </c:choose>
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

<meta charset="UTF-8">
<title>My Tickets</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

	<div class="container">

		<a class="navbar-brand fw-bold" href="userDashboard">
			SkyWay Airlines
		</a>

		<a href="userDashboard" class="btn btn-outline-light btn-sm">
			Dashboard
		</a>

	</div>

</nav>

<div class="container mt-5">

	<h3 class="mb-4">My Tickets</h3>

	<div class="card shadow p-4">

		<table class="table table-striped">

			<thead class="table-dark">

				<tr>

					<th>PNR</th>
					<th>Flight</th>
					<th>Route</th>
					<th>Journey Date</th>
					<th>Passenger Name</th>
					<th>Seat No</th>
					<th>Status</th>

				</tr>

			</thead>

			<tbody>

				<c:choose>

					<c:when test="${not empty tickets}">

						<c:forEach var="t" items="${tickets}">

							<tr>

								<td>${t.pnrNo}</td>
								<td>${t.flightNumber}</td>
								<td>${t.source} → ${t.destination}</td>
								<td>${t.journeyDate}</td>
								<td>${t.passengerName}</td>
								<td>${t.seatNo}</td>
								<td>${t.status}</td>

							</tr>

						</c:forEach>

					</c:when>

					<c:otherwise>

						<tr>

							<td colspan="7" class="text-center text-danger">
								You have no tickets yet
							</td>

						</tr>

					</c:otherwise>

				</c:choose>

			</tbody>

		</table>

	</div>

</div>

</body>
</html> --%>