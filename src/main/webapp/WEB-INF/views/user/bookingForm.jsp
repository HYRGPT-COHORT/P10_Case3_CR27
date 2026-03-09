<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Book Flight</title>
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

    .page-wrap{
      padding: 26px 0 48px;
    }

    .page-title{
      font-weight: 800;
      letter-spacing: .2px;
      margin: 0 0 6px 0;
    }

    .page-subtitle{
      color: var(--muted);
      margin-bottom: 14px;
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
    }

    .form-label{
      font-weight: 700;
      color:#1f2937;
      margin-bottom: 6px;
    }

    .form-control{
      border-radius: 12px;
      border: 1px solid rgba(17,24,39,0.14);
      padding: 10px 12px;
    }

    .form-control:focus{
      border-color: rgba(0,124,176,0.55);
      box-shadow: 0 0 0 .25rem rgba(0,124,176,0.18);
    }

    .btn-primary{
      border-radius: 12px;
      font-weight: 800;
      padding: 10px 16px;
      box-shadow: 0 14px 26px rgba(0,124,176,0.18);
      background-color: var(--blue);
      border-color: var(--blue);
    }

    .btn-primary:hover{
      background-color: #0076A8;
      border-color: #0076A8;
    }

    .hint{
      color: var(--muted);
      font-size: .9rem;
      margin-top: 10px;
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-dark bg-dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>
       <div>
        <a href="userDashboard" class="btn btn-outline-light btn-sm">Dashboard</a>
      </div>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container mt-4">
      <h3 class="page-title">Book Flight</h3>
      <div class="page-subtitle">Select how many passengers will travel</div>

      <div class="card shadow p-4">
        <form action="passengerDetails" method="post">
          <input type="hidden" name="flightId" value="${flightId}">
          <input type="hidden" name="journeyDate" value="${journeyDate}">

          <div class="mb-3">
            <label class="form-label">Number of Passengers</label>
            <input type="number" name="passengerCount" class="form-control" min="1" max="10" required>
            <div class="hint">Allowed range: 1 to 10 passengers.</div>
          </div>

          <button type="submit" class="btn btn-primary w-100">Continue</button>
        </form>
      </div>
    </div>
  </div>
</body>
</html>

