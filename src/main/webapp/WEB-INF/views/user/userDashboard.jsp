<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>User Dashboard</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root{
      /* Mature, restrained palette */
      --ink:#0f172a;
      --muted:#64748b;
      --bg:#f7f8fb;

      --nav1:#0b1220;
      --nav2:#111827;

      --card-bg: rgba(255,255,255,0.92);
      --border: rgba(15, 23, 42, 0.10);

      --shadow: 0 10px 26px rgba(2, 6, 23, 0.08);
      --shadow-hover: 0 18px 44px rgba(2, 6, 23, 0.12);

      --radius-lg: 18px;
      --radius-md: 14px;

      /* Accents (used subtly) */
      --accent-blue:#005587;
      --accent-green:#26890D;
      --accent-amber:#ED8B00;
    }

    *{ box-sizing:border-box; }
    html, body{ height:100%; }

    body{
      min-height:100vh;
      margin:0;
      color: var(--ink);
      background:
        radial-gradient(1000px 500px at 12% -12%, rgba(0,169,224,0.10), transparent 55%),
        radial-gradient(900px 480px at 92% -5%, rgba(134,188,37,0.10), transparent 60%),
        var(--bg);
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
    }

    /* Navbar */
    .navbar{
      background: linear-gradient(90deg, var(--nav1), var(--nav2)) !important;
      border-bottom: 1px solid rgba(255,255,255,0.08);
    }
    .navbar-brand{ letter-spacing:.2px; }
    .welcome{
      max-width: 44vw;
      overflow:hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
      opacity: .95;
    }

    /* Buttons (keep your classes/logic; just refine visuals) */
    .btn{
      border-radius: 999px;
      font-weight: 800;
      padding: .58rem .9rem;
    }
    .btn.btn-sm{ padding: .42rem .75rem; }
    .btn:focus{ box-shadow: 0 0 0 .25rem rgba(0,169,224,.18); }

    .btn-primary{
      background-color: var(--accent-blue);
      border-color: var(--accent-blue);
      box-shadow: 0 12px 22px rgba(0,85,135,0.16);
    }
    .btn-primary:hover{
      background-color:#004b75;
      border-color:#004b75;
    }

    .btn-success{
      background-color: var(--accent-green);
      border-color: var(--accent-green);
      box-shadow: 0 12px 22px rgba(38,137,13,0.16);
    }
    .btn-success:hover{
      background-color:#1f6f0b;
      border-color:#1f6f0b;
    }

    .btn-warning{
      background-color: var(--accent-amber);
      border-color: var(--accent-amber);
      color: #111827;
      box-shadow: 0 12px 22px rgba(237,139,0,0.16);
    }
    .btn-warning:hover{
      background-color:#d47c00;
      border-color:#d47c00;
      color:#111827;
    }

    /* Layout */
    .page-wrap{ padding: 26px 0 52px; }

    .container-narrow{ max-width: 1020px; }

    /* Header (more “executive” than “hero”) */
    .hero{
      border: 1px solid rgba(15, 23, 42, 0.08);
      border-radius: var(--radius-lg);
      background: rgba(255,255,255,0.80);
      backdrop-filter: blur(6px);
      box-shadow: 0 8px 24px rgba(2, 6, 23, 0.06);
      padding: 18px 18px 14px;
      margin-bottom: 18px;
      position: relative;
      overflow: hidden;
    }
    .hero::before{
      content:"";
      position:absolute;
      inset:0;
      background:
        radial-gradient(820px 220px at 15% 0%, rgba(0,169,224,0.08), transparent 60%),
        radial-gradient(780px 220px at 85% 0%, rgba(134,188,37,0.08), transparent 60%);
      pointer-events:none;
    }
    .hero > *{ position:relative; }

    h2{
      font-weight: 950;
      letter-spacing: .2px;
      margin:0;
      line-height: 1.15;
      font-size: clamp(1.35rem, 1.0rem + 1.2vw, 1.9rem);
    }
    .subtitle{
      margin-top: 8px;
      color: var(--muted);
    }

    /* Cards (left-aligned, calmer, consistent heights) */
    .dash-grid{ margin-top: 4px; }

    .dash-card{
      height: 100%;
      border: 1px solid var(--border) !important;
      border-radius: var(--radius-lg) !important;
      background: var(--card-bg) !important;
      backdrop-filter: blur(6px);
      box-shadow: var(--shadow) !important;
      overflow: hidden;
      transition: transform .16s ease, box-shadow .16s ease, border-color .16s ease;
    }
    .dash-card:hover{
      transform: translateY(-2px);
      box-shadow: var(--shadow-hover) !important;
      border-color: rgba(15, 23, 42, 0.16) !important;
    }

    .dash-card .card-body{
      display:flex;
      flex-direction:column;
      height:100%;
      padding: 18px 18px 16px;
      gap: 10px;
    }

    .card-top{
      display:flex;
      align-items:center;
      gap: 12px;
    }

    .icon-badge{
      width: 44px;
      height: 44px;
      border-radius: 14px;
      display:flex;
      align-items:center;
      justify-content:center;
      border: 1px solid rgba(15, 23, 42, 0.10);
      background: rgba(255,255,255,0.9);
      box-shadow: 0 8px 18px rgba(2,6,23,0.06);
      flex: 0 0 auto;
    }
    .icon-badge svg{ width: 22px; height: 22px; }

    .icon-blue{ background: rgba(0,85,135,0.08); border-color: rgba(0,85,135,0.16); }
    .icon-green{ background: rgba(38,137,13,0.10); border-color: rgba(38,137,13,0.18); }
    .icon-amber{ background: rgba(237,139,0,0.12); border-color: rgba(237,139,0,0.20); }

    .dash-card h5{
      font-weight: 950;
      letter-spacing: .15px;
      margin: 0;
      font-size: 1.06rem;
    }
    .dash-card p{
      color: var(--muted);
      margin: .15rem 0 0;
      line-height: 1.35;
    }

    .dash-divider{
      height: 1px;
      background: rgba(15, 23, 42, 0.08);
      margin: 4px 0 2px;
    }

    .card-actions{
      margin-top: auto;
      padding-top: 6px;
    }

    @media (max-width: 576px){
      .welcome{ max-width: 55vw; }
    }
  </style>
</head>

<body>
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container container-narrow">
      <a class="navbar-brand fw-bold" href="home">SkyWay Airlines</a>
      <div class="d-flex align-items-center">
        <span class="text-white me-3 welcome">Welcome, ${loggedInUser.email}</span>
        <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
      </div>
    </div>
  </nav>

  <div class="page-wrap">
    <div class="container container-narrow mt-4">

      <div class="hero">
        <h2 class="mb-0">User Dashboard</h2>
        <div class="subtitle">Quick access to flights, bookings, and tickets.</div>
      </div>

      <div class="row g-4 dash-grid row-cols-1 row-cols-md-2 row-cols-lg-3 align-items-stretch">
        <div class="col">
          <div class="card dash-card">
            <div class="card-body">
              <div class="card-top">
                <div class="icon-badge icon-blue" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none">
                    <path d="M10 3h4l1 6-3 2-3-2 1-6Z" stroke="#005587" stroke-width="2" stroke-linejoin="round"/>
                    <path d="M3 14l8-3 2 2 8 3-2 2-6-1-6 1-4-2Z" stroke="#005587" stroke-width="2" stroke-linejoin="round"/>
                  </svg>
                </div>
                <div>
                  <h5>Search Flights</h5>
                  <p>Find available flights</p>
                </div>
              </div>

              <div class="dash-divider"></div>

              <div class="card-actions">
                <a href="home" class="btn btn-primary w-100">Search</a>
              </div>
            </div>
          </div>
        </div>

        <div class="col">
          <div class="card dash-card">
            <div class="card-body">
              <div class="card-top">
                <div class="icon-badge icon-green" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none">
                    <path d="M7 7h10v14H7V7Z" stroke="#26890D" stroke-width="2" stroke-linejoin="round"/>
                    <path d="M9 3h6v4H9V3Z" stroke="#26890D" stroke-width="2" stroke-linejoin="round"/>
                    <path d="M9 11h6M9 15h6" stroke="#26890D" stroke-width="2" stroke-linecap="round"/>
                  </svg>
                </div>
                <div>
                  <h5>My Bookings</h5>
                  <p>View your bookings</p>
                </div>
              </div>

              <div class="dash-divider"></div>

              <div class="card-actions">
                <a href="myBookings" class="btn btn-success w-100">View</a>
              </div>
            </div>
          </div>
        </div>

        <div class="col">
          <div class="card dash-card">
            <div class="card-body">
              <div class="card-top">
                <div class="icon-badge icon-amber" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none">
                    <path d="M7 3h10v18H7V3Z" stroke="#ED8B00" stroke-width="2" stroke-linejoin="round"/>
                    <path d="M9 7h6M9 11h6M9 15h4" stroke="#ED8B00" stroke-width="2" stroke-linecap="round"/>
                  </svg>
                </div>
                <div>
                  <h5>My Tickets</h5>
                  <p>Download ticket details</p>
                </div>
              </div>

              <div class="dash-divider"></div>

              <div class="card-actions">
                <a href="myTickets" class="btn btn-warning w-100">View</a>
              </div>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</body>
</html>
