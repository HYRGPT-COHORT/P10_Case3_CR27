<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
  <title>Admin Dashboard</title>

  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      --bg: #f6f8fb;
      --ink: #0f172a;
      --muted: #64748b;
      --nav1: #0b1220;
      --nav2: #111827;

      --card-bg: rgba(255,255,255,0.92);
      --card-border: rgba(15, 23, 42, 0.10);

      --shadow: 0 10px 30px rgba(2, 6, 23, 0.08);
      --shadow-hover: 0 18px 44px rgba(2, 6, 23, 0.12);

      --radius-lg: 18px;
      --radius-md: 14px;
    }

    *{ box-sizing: border-box; }
    html, body{ height: 100%; }

    body{
      margin: 0;
      color: var(--ink);
      background:
        radial-gradient(1200px 520px at 10% -10%, rgba(0,123,176,0.16), transparent 55%),
        radial-gradient(900px 500px at 90% 0%, rgba(134,188,37,0.14), transparent 60%),
        var(--bg);
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
    }

    /* Navbar */
    .navbar{
      background: linear-gradient(90deg, var(--nav1), var(--nav2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }
    .navbar .navbar-brand{
      letter-spacing: .2px;
    }
    .logout-btn{
      border-radius: 999px;
      padding: .42rem .75rem;
      font-weight: 700;
    }

    /* Page spacing */
    .page-wrap{
      padding: 26px 0 46px;
    }

    /* Header block */
    .page-head{
      background: rgba(255,255,255,0.75);
      border: 1px solid rgba(15, 23, 42, 0.08);
      border-radius: var(--radius-lg);
      box-shadow: 0 8px 24px rgba(2, 6, 23, 0.06);
      padding: 18px 18px;
      backdrop-filter: blur(6px);
    }
    .page-title{
      margin: 0;
      font-weight: 900;
      letter-spacing: .2px;
      line-height: 1.15;
      font-size: clamp(1.35rem, 1.0rem + 1.2vw, 1.9rem);
    }
    .page-subtitle{
      margin: .35rem 0 0;
      color: var(--muted);
    }

    /* Cards layout */
    .dash-grid{
      margin-top: 18px;
    }

    .dash-card{
      height: 100%;
      border: 1px solid var(--card-border);
      border-radius: var(--radius-lg);
      background: var(--card-bg);
      backdrop-filter: blur(6px);
      box-shadow: var(--shadow);
      transition: transform .16s ease, box-shadow .16s ease, border-color .16s ease;
      overflow: hidden;
    }
    .dash-card:hover{
      transform: translateY(-2px);
      box-shadow: var(--shadow-hover);
      border-color: rgba(15, 23, 42, 0.16);
    }

    .dash-card .card-body{
      display: flex;
      flex-direction: column;
      gap: 10px;
      padding: 20px;
      text-align: left;
    }

    .card-top{
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .card-icon{
      width: 44px;
      height: 44px;
      border-radius: 12px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      border: 1px solid rgba(2, 6, 23, 0.10);
      background: rgba(255,255,255,0.9);
      flex: 0 0 auto;
    }
    .card-icon svg{ width: 22px; height: 22px; }

    .card-title{
      margin: 0;
      font-weight: 900;
      font-size: 1.05rem;
      letter-spacing: .15px;
    }
    .card-desc{
      margin: 0;
      color: var(--muted);
      line-height: 1.35;
    }

    .card-actions{
      margin-top: auto;
      padding-top: 8px;
    }

    .btn{
      border-radius: var(--radius-md);
      font-weight: 800;
      padding: .72rem .9rem;
    }
    .btn:focus{
      box-shadow: 0 0 0 .25rem rgba(0,123,176,.18);
    }

    /* Footer note */
    .footer-note{
      margin-top: 14px;
      color: var(--muted);
      font-size: .95rem;
    }

    /* Container width (keeps cards nicely aligned on wide screens) */
    .container-narrow{
      max-width: 980px;
    }

    /* Small touch: card divider line */
    .dash-divider{
      height: 1px;
      background: rgba(15, 23, 42, 0.08);
      margin: 6px 0 2px;
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-dark">
    <div class="container container-narrow">
      <a class="navbar-brand fw-bold" href="#">SkyWay Airlines - Admin</a>
      <a href="logout" class="btn btn-outline-light btn-sm logout-btn">Logout</a>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container container-narrow">
      <div class="page-head mt-3">
        <h2 class="page-title">Admin Dashboard</h2>
        <p class="page-subtitle">Manage flights and system operations</p>
      </div>

      <div class="row g-4 dash-grid row-cols-1 row-cols-md-2 justify-content-center align-items-stretch">
        <div class="col">
          <div class="card dash-card">
            <div class="card-body">
              <div class="card-top">
                <div class="card-icon" aria-hidden="true">
                  <!-- Plane + plus icon -->
                  <svg viewBox="0 0 24 24" fill="none">
                    <path d="M12 2v6m0 0l3 3m-3-3L9 11" stroke="#0d6efd" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                    <path d="M3 13l8-2 3 10-2 1-3-7-5 1-1-3z" fill="#0d6efd" opacity=".18"/>
                    <path d="M21 13l-8-2-1 4 6 2 1-4z" fill="#0d6efd" opacity=".18"/>
                  </svg>
                </div>
                <div>
                  <h5 class="card-title">Add Flight</h5>
                  <p class="card-desc">Create new flight</p>
                </div>
              </div>

              <div class="dash-divider"></div>

              <div class="card-actions">
                <a href="addFlight" class="btn btn-primary w-100">Add Flight</a>
              </div>
            </div>
          </div>
        </div>

        <div class="col">
          <div class="card dash-card">
            <div class="card-body">
              <div class="card-top">
                <div class="card-icon" aria-hidden="true">
                  <!-- List icon -->
                  <svg viewBox="0 0 24 24" fill="none">
                    <path d="M8 6h13M8 12h13M8 18h13" stroke="#198754" stroke-width="2" stroke-linecap="round"/>
                    <path d="M3.5 6.5h1v1h-1v-1zM3.5 11.5h1v1h-1v-1zM3.5 17.5h1v1h-1v-1z" fill="#198754"/>
                  </svg>
                </div>
                <div>
                  <h5 class="card-title">View Flights</h5>
                  <p class="card-desc">Manage flights</p>
                </div>
              </div>

              <div class="dash-divider"></div>

              <div class="card-actions">
                <a href="viewFlightsAdmin" class="btn btn-success w-100">View Flights</a>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="footer-note">Tip: Use “View Flights” to edit or deactivate schedules.</div>
    </div>
  </div>
</body>
</html>

