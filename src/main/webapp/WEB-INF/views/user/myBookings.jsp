
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <title>My Bookings</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      --nav-1:#0b1220;
      --nav-2:#111827;

      --bg:#f7f8fb;
      --ink:#0f172a;
      --muted:#64748b;

      --border:rgba(15, 23, 42, 0.10);
      --border-2:rgba(15, 23, 42, 0.14);

      --shadow: 0 10px 28px rgba(2, 6, 23, 0.08);

      --blue:#1D4F91;
      --blue-ink:#163d72;

      --green:#26890D;
      --amber:#B45309;
      --red:#B42318;
    }

    *{ box-sizing:border-box; }
    html, body{ height:100%; }

    body{
      min-height:100vh;
      margin:0;
      color: var(--ink);
      background:
        radial-gradient(1100px 520px at 12% -12%, rgba(98,181,229,0.12), transparent 58%),
        radial-gradient(900px 480px at 92% -6%, rgba(196,214,0,0.10), transparent 62%),
        var(--bg);
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
    }

    .container-narrow{ max-width: 1060px; }

    .navbar{
      background: linear-gradient(90deg, var(--nav-1), var(--nav-2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }
    .navbar-brand{ letter-spacing: .2px; }
    .navbar .btn{
      border-radius: 999px;
      font-weight: 750;
      padding: .42rem .75rem;
    }

    .page-wrap{ padding: 26px 0 48px; }

    .page-head{
      display:flex;
      align-items:flex-end;
      justify-content:space-between;
      gap: 12px;
      margin: 0 0 14px 0;
    }

    .page-title{
      font-weight: 900;
      letter-spacing: .2px;
      margin: 0;
      line-height: 1.15;
    }

    .page-subtitle{
      margin: 6px 0 0 0;
      color: var(--muted);
      font-weight: 600;
      font-size: .95rem;
    }

    .table-shell{
      border: 1px solid var(--border);
      border-radius: 18px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: var(--shadow);
      overflow: hidden;
    }

    .table{ margin: 0; }

    .table thead th{
      padding: 14px 14px;
      font-size: .92rem;
      letter-spacing: .2px;
      border-color: rgba(255,255,255,0.10);
      white-space: nowrap;
      vertical-align: middle;
      text-align: center !important;
    }

    .table thead.table-dark th{
      background: linear-gradient(90deg, #0b1220, #121a2a);
      text-align: center !important;
    }

    .table tbody td{
      padding: 12px 14px;
      vertical-align: middle;
      border-color: rgba(15, 23, 42, 0.08);
      color: rgba(15, 23, 42, 0.92);
    }

    .table-striped>tbody>tr:nth-of-type(odd)>*{
      background-color: rgba(2, 6, 23, 0.015);
    }

    .table tbody tr:hover > *{
      background-color: rgba(98,181,229,0.06);
    }

    .btn{
      border-radius: 12px;
      font-weight: 800;
    }

    .btn-primary{
      background-color: var(--blue);
      border-color: var(--blue);
      box-shadow: 0 10px 18px rgba(29,79,145,0.14);
    }
    .btn-primary:hover{
      background-color: var(--blue-ink);
      border-color: var(--blue-ink);
    }

    .btn-danger{
      background-color: var(--red);
      border-color: var(--red);
      box-shadow: 0 10px 18px rgba(180,35,24,0.12);
    }
    .btn-danger:hover{
      background-color: #8f1e14;
      border-color: #8f1e14;
    }

    .status-pill{
      display:inline-flex;
      align-items:center;
      gap: 8px;
      padding: 5px 10px;
      border-radius: 999px;
      border: 1px solid rgba(15, 23, 42, 0.10);
      font-weight: 850;
      font-size: .82rem;
      letter-spacing: .14px;
      background: rgba(255,255,255,0.86);
      white-space: nowrap;
    }

    .dot{
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: var(--muted);
      flex: 0 0 8px;
    }

    .status-confirmed{ border-color: rgba(38,137,13,0.18); background: rgba(38,137,13,0.06); }
    .status-confirmed .dot{ background: var(--green); }

    .status-cancelled{ border-color: rgba(180,35,24,0.22); background: rgba(180,35,24,0.06); }
    .status-cancelled .dot{ background: var(--red); }

    .status-pending{ border-color: rgba(180,83,9,0.22); background: rgba(180,83,9,0.06); }
    .status-pending .dot{ background: var(--amber); }

    .trip-upcoming{ border-color: rgba(29,79,145,0.18); background: rgba(29,79,145,0.06); }
    .trip-upcoming .dot{ background: var(--blue); }

    .trip-completed{ border-color: rgba(38,137,13,0.18); background: rgba(38,137,13,0.06); }
    .trip-completed .dot{ background: var(--green); }

    /* NEW: keep buttons tidy per-cell */
    .cell-actions{
      display:flex;
      justify-content:center;
      align-items:center;
    }

    @media (max-width: 576px){
      .page-head{ flex-direction: column; align-items: flex-start; }
      .table thead{ display:none; }
      .table, .table tbody, .table tr, .table td{ display:block; width:100%; }
      .table tr{
        border-bottom: 1px solid rgba(15, 23, 42, 0.08);
        padding: 10px 12px;
      }
      .table td{
        border: 0;
        padding: 6px 0;
      }
      .table td[data-label]::before{
        content: attr(data-label);
        display:block;
        color: var(--muted);
        font-weight: 800;
        font-size: .78rem;
        margin-bottom: 2px;
        letter-spacing: .15px;
        text-transform: uppercase;
      }
      .cell-actions{ justify-content:flex-start; }
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container container-narrow">
      <a class="navbar-brand fw-bold" href="userDashboard"> SkyWay Airlines </a>
      <div>
        <a href="userDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>
      </div>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container container-narrow mt-4">
      <div class="page-head">
        <div>
          <h3 class="page-title">My Bookings</h3>
          <div class="page-subtitle">View status, trip timing, and actions.</div>
        </div>
      </div>

      <div class="table-shell">
        <div class="table-responsive">
          <table class="table table-striped">
            <thead class="table-dark">
              <tr>
                <th>Booking ID</th>
                <th>Flight</th>
                <th>Journey Date</th>
                <th>Trip</th>
                <th>Status</th>
                <th>View Ticket</th>   <%-- NEW: split headers --%>
                <th>Cancel Ticket</th> <%-- NEW: split headers --%>
              </tr>
            </thead>

            <tbody>
              <c:forEach var="b" items="${bookings}">
                <tr>
                  <td data-label="Booking ID">${b.bookingId}</td>
                  <td data-label="Flight">${b.flightNumber}</td>
                  <td data-label="Journey Date">${b.journeyDate}</td>

                  <td data-label="Trip">
                    <c:choose>
                      <c:when test="${b.tripTiming == 'COMPLETED'}">
                        <span class="status-pill trip-completed"><span class="dot"></span>${b.tripTiming}</span>
                      </c:when>
                      <c:otherwise>
                        <span class="status-pill trip-upcoming"><span class="dot"></span>${b.tripTiming}</span>
                      </c:otherwise>
                    </c:choose>
                  </td>

                  <td data-label="Status">
                    <c:choose>
                      <c:when test="${b.status == 'CANCELLED'}">
                        <span class="status-pill status-cancelled"><span class="dot"></span>${b.status}</span>
                      </c:when>
                      <c:when test="${b.status == 'CONFIRMED'}">
                        <span class="status-pill status-confirmed"><span class="dot"></span>${b.status}</span>
                      </c:when>
                      <c:otherwise>
                        <span class="status-pill status-pending"><span class="dot"></span>${b.status}</span>
                      </c:otherwise>
                    </c:choose>
                  </td>

                  <%-- NEW: View Ticket column (logic unchanged) --%>
                  <td data-label="View Ticket">
                    <div class="cell-actions">
                      <a href="viewTicket?bookingId=${b.bookingId}" class="btn btn-primary btn-sm">View Ticket</a>
                    </div>
                  </td>

                  <%-- NEW: Cancel Ticket column (logic unchanged) --%>
                  <td data-label="Cancel Ticket">
                    <div class="cell-actions">
                      <form action="cancelBooking" method="post" style="display: inline;">
                        <input type="hidden" name="bookingId" value="${b.bookingId}" />

                        <c:choose>
                          <c:when test="${b.status == 'CANCELLED'}">
                            <button class="btn btn-danger btn-sm" disabled>Cancelled</button>
                          </c:when>
                          <c:otherwise>
                            <button type="submit" class="btn btn-danger btn-sm">Cancel Booking</button>
                          </c:otherwise>
                        </c:choose>
                      </form>
                    </div>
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





<%-- <%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
  <title>My Bookings</title>

  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      --dark-1:#0b1220;
      --dark-2:#111827;
      --blue:#007CB0;
      --blue-2:#00A9E0;
      --green:#86BC25;
      --text:#111827;
      --muted:#6b7280;
      --border:rgba(15, 23, 42, 0.10);
    }

    body{
      min-height:100vh;
      background:
        radial-gradient(1200px 520px at 10% -10%, rgba(0,124,176,0.18), transparent 55%),
        radial-gradient(900px 460px at 90% 0%, rgba(134,188,37,0.14), transparent 60%),
        #f6f8fb;
      color: var(--text);
    }

    .navbar{
      background: linear-gradient(90deg, var(--dark-1), var(--dark-2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }

    .navbar .btn{
      border-radius: 999px;
      font-weight: 700;
    }

    .page-wrap{
      padding: 26px 0 48px;
    }

    .page-title{
      font-weight: 800;
      letter-spacing: .2px;
      margin: 0 0 14px 0;
    }

    .table-shell{
      border: 1px solid var(--border);
      border-radius: 16px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
      overflow: hidden;
    }

    .table{
      margin: 0;
    }

    .table thead.table-dark th{
      background: linear-gradient(90deg, var(--dark-1), var(--dark-2));
      border-color: rgba(255,255,255,0.08);
      white-space: nowrap;
    }

    .table tbody td{
      vertical-align: middle;
      border-color: rgba(17,24,39,0.08);
    }

    .table-striped>tbody>tr:nth-of-type(odd)>*{
      background-color: rgba(2, 6, 23, 0.02);
    }

    .btn{
      border-radius: 12px;
      font-weight: 700;
    }

    .btn-primary{
      background-color: var(--blue);
      border-color: var(--blue);
      box-shadow: 0 12px 22px rgba(0,124,176,0.18);
    }

    .btn-primary:hover{
      background-color: #0076A8;
      border-color: #0076A8;
    }

    .btn-danger{
      box-shadow: 0 12px 22px rgba(218,41,28,0.14);
    }

    .status-pill{
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 4px 10px;
      border-radius: 999px;
      border: 1px solid rgba(17,24,39,0.10);
      font-weight: 800;
      font-size: .85rem;
      letter-spacing: .15px;
      background: #fff;
      white-space: nowrap;
    }

    .dot{
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: var(--muted);
      flex: 0 0 8px;
    }

    .status-confirmed .dot{ background: var(--green); }
    .status-cancelled .dot{ background: #DA291C; }
    .status-pending .dot{ background: #ED8B00; }

    .actions{
      display:flex;
      flex-wrap: wrap;
      gap: 8px;
      align-items: center;
    }

    /* Mobile-friendly table */
    @media (max-width: 576px){
      .table thead{ display:none; }
      .table, .table tbody, .table tr, .table td{ display:block; width:100%; }
      .table tr{
        border-bottom: 1px solid rgba(17,24,39,0.08);
        padding: 10px 12px;
      }
      .table td{
        border: 0;
        padding: 6px 0;
      }
      .table td[data-label]::before{
        content: attr(data-label);
        display:block;
        color: var(--muted);
        font-weight: 700;
        font-size: .8rem;
        margin-bottom: 2px;
      }
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="userDashboard"> SkyWay Airlines </a>
      <div>
        <a href="userDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>
      </div>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container mt-4">
      <h3 class="page-title">My Bookings</h3>

      <div class="table-shell">
        <div class="table-responsive">
          <table class="table table-striped">
            <thead class="table-dark">
              <tr>
                <th>Booking ID</th>
                <th>Flight</th>
                <th>Journey Date</th>
                <th>Status</th>
                <th>Action</th>
              </tr>
            </thead>

            <tbody>
              <c:forEach var="b" items="${bookings}">
                <tr>
                  <td data-label="Booking ID">${b.bookingId}</td>
                  <td data-label="Flight">${b.flightNumber}</td>
                  <td data-label="Journey Date">${b.journeyDate}</td>

                  <td data-label="Status">
                    <c:choose>
                      <c:when test="${b.status == 'CANCELLED'}">
                        <span class="status-pill status-cancelled"><span class="dot"></span>${b.status}</span>
                      </c:when>
                      <c:when test="${b.status == 'CONFIRMED'}">
                        <span class="status-pill status-confirmed"><span class="dot"></span>${b.status}</span>
                      </c:when>
                      <c:otherwise>
                        <span class="status-pill status-pending"><span class="dot"></span>${b.status}</span>
                      </c:otherwise>
                    </c:choose>
                  </td>

                  <td data-label="Action">
                    <div class="actions">
                      <a href="viewTicket?bookingId=${b.bookingId}" class="btn btn-primary btn-sm">View Ticket</a>

                      <form action="cancelBooking" method="post" style="display: inline;">
                        <input type="hidden" name="bookingId" value="${b.bookingId}" />

                        <c:choose>
                          <c:when test="${b.status == 'CANCELLED'}">
                            <button class="btn btn-danger btn-sm" disabled>Cancelled</button>
                          </c:when>
                          <c:otherwise>
                            <button type="submit" class="btn btn-danger btn-sm">Cancel Booking</button>
                          </c:otherwise>
                        </c:choose>
                      </form>
                    </div>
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
 --%> 
