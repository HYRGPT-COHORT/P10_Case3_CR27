<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Passenger Details</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      /* Palette (blue/green + professional dark) */
      --sky-dark:#0b1220;
      --sky-dark-2:#111827;
      --sky-blue:#007CB0;
      --sky-blue-2:#00A9E0;
      --sky-green:#86BC25;
      --sky-green-2:#43B02A;
      --text:#111827;
      --muted:#6b7280;
      --card-border:rgba(15, 23, 42, 0.10);
    }

    body{
      min-height: 100vh;
      background:
        radial-gradient(1200px 520px at 10% -10%, rgba(0, 124, 176, 0.18), transparent 55%),
        radial-gradient(900px 460px at 90% 0%, rgba(134, 188, 37, 0.14), transparent 60%),
        #f6f8fb;
      color: var(--text);
    }

    .navbar{
      background: linear-gradient(90deg, var(--sky-dark), var(--sky-dark-2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }

    .page-wrap{
      padding: 28px 0 46px;
    }

    .page-header{
      display:flex;
      align-items:flex-end;
      justify-content:space-between;
      gap: 12px;
      margin-bottom: 16px;
    }

    .page-title{
      font-weight: 800;
      letter-spacing: .2px;
      margin: 0;
    }

    .page-subtitle{
      color: var(--muted);
      margin: 6px 0 0 0;
    }

    .content-shell{
      border: 1px solid var(--card-border);
      border-radius: 16px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
      padding: 18px;
    }

    .passenger-card{
      position: relative;
      border: 1px solid var(--card-border);
      border-radius: 14px;
      background: #fff;
      box-shadow: 0 10px 26px rgba(2, 6, 23, 0.06);
      overflow: hidden;
    }

    .passenger-card::before{
      content:"";
      position:absolute;
      left:0; top:0; bottom:0;
      width: 6px;
      background: linear-gradient(180deg, var(--sky-green), var(--sky-blue));
    }

    .passenger-card-inner{
      padding: 16px 16px 12px 18px; /* extra left for accent bar */
    }

    .passenger-title{
      display:flex;
      align-items:center;
      justify-content:space-between;
      gap: 10px;
      margin-bottom: 10px;
    }

    .passenger-title h5{
      margin: 0;
      font-weight: 800;
      letter-spacing: .2px;
    }

    .passenger-badge{
      font-weight: 700;
      color: var(--sky-dark);
      background: rgba(134, 188, 37, 0.16);
      border: 1px solid rgba(134, 188, 37, 0.28);
      border-radius: 999px;
      padding: 4px 10px;
      font-size: .85rem;
      white-space: nowrap;
    }

    label{
      font-weight: 700;
      color: #1f2937;
      margin-bottom: 6px;
    }

    .form-control, .form-select{
      border-radius: 12px;
      border: 1px solid rgba(17,24,39,0.14);
      padding: 10px 12px;
    }

    .form-control:focus, .form-select:focus{
      border-color: rgba(0, 124, 176, 0.55);
      box-shadow: 0 0 0 .25rem rgba(0, 124, 176, 0.18);
    }

    .grid-2{
      display:grid;
      grid-template-columns: 1fr;
      gap: 12px;
    }

    @media (min-width: 768px){
      .grid-2{
        grid-template-columns: 1.2fr .8fr;
      }
    }

    .actions{
      margin-top: 14px;
      display:flex;
      gap: 12px;
      justify-content:flex-end;
    }

    .btn-confirm{
      border-radius: 12px;
      font-weight: 800;
      padding: 10px 16px;
      box-shadow: 0 14px 26px rgba(67, 176, 42, 0.18);
    }

    .btn-confirm:hover{
      filter: brightness(0.98);
    }

    .helper-note{
      color: var(--muted);
      font-size: .9rem;
      margin-top: 10px;
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container mt-3">
      <div class="content-shell">

        <div class="page-header">
          <div>
            <h3 class="page-title">Passenger Details</h3>
            <div class="page-subtitle">Enter details exactly as on ID</div>
          </div>
        </div>

        <form action="confirmBooking" method="post">
          <input type="hidden" name="flightId" value="${flightId}">
          <input type="hidden" name="journeyDate" value="${journeyDate}">
          <input type="hidden" name="passengerCount" value="${passengerCount}">

          <c:forEach var="i" begin="1" end="${passengerCount}">
            <div class="passenger-card mb-3">
              <div class="passenger-card-inner">
                <div class="passenger-title">
                  <h5>Passenger ${i}</h5>
                  <span class="passenger-badge">Traveler ${i} of ${passengerCount}</span>
                </div>

                <div class="mb-3">
                  <label>Name</label>
                  <input type="text" name="passengerName[]" class="form-control" required>
                </div>

                <div class="grid-2 mb-2">
                  <div>
                    <label>Age</label>
                    <input type="number" name="age[]" class="form-control" required>
                  </div>

                  <div>
                    <label>Gender</label>
                    <select name="gender[]" class="form-select">
                      <option>Male</option>
                      <option>Female</option>
                    </select>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>

          <div class="actions">
            <button class="btn btn-success btn-confirm">Confirm Booking</button>
          </div>

          <div class="helper-note">You’ll review fare and final details next.</div>
        </form>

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
<title>Passenger Details</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<nav class="navbar navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>
		</div>
	</nav>

	<div class="container mt-5">

		<h3>Passenger Details</h3>

		<form action="confirmBooking" method="post">

			<input type="hidden" name="flightId" value="${flightId}"> <input
				type="hidden" name="journeyDate" value="${journeyDate}"> <input
				type="hidden" name="passengerCount" value="${passengerCount}">

			<c:forEach var="i" begin="1" end="${passengerCount}">

				<div class="card p-3 mb-3">

					<h5>Passenger ${i}</h5>

					<div class="mb-2">
						<label>Name</label> <input type="text" name="passengerName[]"
							class="form-control" required>
					</div>

					<div class="mb-2">
						<label>Age</label> <input type="number" name="age[]"
							class="form-control" required>
					</div>

					<div class="mb-2">
						<label>Gender</label> <select name="gender[]" class="form-control">
							<option>Male</option>
							<option>Female</option>
						</select>
					</div>

				</div>

			</c:forEach>

			<button class="btn btn-success">Confirm Booking</button>

		</form>

	</div>

</body>
</html> --%>