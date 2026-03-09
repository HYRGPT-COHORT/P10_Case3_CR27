<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
  <title>Booking Successful</title>

  <!-- Bootstrap (UI only; no logic changes) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body{
      min-height: 100vh;
      margin: 0;
      background:
        radial-gradient(1100px 500px at 10% -10%, rgba(0, 123, 176, 0.16), transparent 55%),
        radial-gradient(900px 450px at 90% 0%, rgba(134, 188, 37, 0.14), transparent 60%),
        #f6f8fb;
      color:#111827;
      display:flex;
      align-items:center;
    }

    .success-card{
      border: 1px solid rgba(15, 23, 42, 0.10);
      border-radius: 16px;
      background: rgba(255,255,255,0.92);
      backdrop-filter: blur(6px);
      box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
      padding: 28px;
    }

    .badge-icon{
      width: 56px;
      height: 56px;
      border-radius: 14px;
      display:flex;
      align-items:center;
      justify-content:center;
      margin: 0 auto 14px;
      background: rgba(25, 135, 84, 0.10);
      border: 1px solid rgba(25, 135, 84, 0.18);
    }

    .badge-icon svg{
      width: 26px;
      height: 26px;
    }

    h2{
      font-weight: 800;
      letter-spacing: .2px;
      margin-bottom: 8px;
      text-align:center;
    }

    p{
      color:#6b7280;
      margin-bottom: 18px;
      text-align:center;
    }

    .btn{
      border-radius: 10px;
      font-weight: 600;
    }

    .hint{
      margin-top: 12px;
      font-size: .9rem;
      color:#6b7280;
      text-align:center;
    }
  </style>
</head>

<body>
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-12 col-sm-10 col-md-7 col-lg-5">

        <div class="success-card text-center">
          <div class="badge-icon" aria-hidden="true">
            <!-- Check icon -->
            <svg viewBox="0 0 24 24" fill="none">
              <path d="M20 6L9 17l-5-5" stroke="#198754" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </div>

          <h2>Booking Successful!</h2>
          <p>Your tickets have been generated.</p>

          <a class="btn btn-success w-100" href="${pageContext.request.contextPath}/userDashboard">
            Go to Dashboard
          </a>

          <div class="hint">You can view your ticket details in the dashboard.</div>
        </div>

      </div>
    </div>
  </div>
</body>
</html>
