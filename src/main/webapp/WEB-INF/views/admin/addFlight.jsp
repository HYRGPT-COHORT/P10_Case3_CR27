<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
:root {
	--dark-1: #0b1220;
	--dark-2: #111827;
	--blue: #007CB0;
	--green: #43B02A;
	--text: #111827;
	--muted: #6b7280;
	--border: rgba(15, 23, 42, 0.10);
}

body {
	min-height: 100vh;
	background: radial-gradient(1200px 520px at 10% -10%, rgba(0, 124, 176, 0.16),
		transparent 55%),
		radial-gradient(900px 460px at 90% 0%, rgba(67, 176, 42, 0.12),
		transparent 60%), #f6f8fb;
	color: var(--text);
}

.page-wrap {
	padding: 34px 0 54px;
}

.shell {
	max-width: 860px;
	margin: 0 auto;
}

.header {
	border: 1px solid var(--border);
	border-radius: 18px;
	background: rgba(255, 255, 255, 0.92);
	backdrop-filter: blur(6px);
	box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
	padding: 18px 18px 14px;
	position: relative;
	overflow: hidden;
	margin-bottom: 14px;
}

.header::before {
	content: "";
	position: absolute;
	inset: 0;
	background: radial-gradient(800px 240px at 15% 0%, rgba(0, 124, 176, 0.10),
		transparent 60%),
		radial-gradient(700px 240px at 85% 0%, rgba(67, 176, 42, 0.10),
		transparent 60%);
	pointer-events: none;
}

.header>* {
	position: relative;
}
.dashboard-header{
display:flex;
justify-content :space-between
}

.title {
	font-weight: 900;
	letter-spacing: .2px;
	margin: 0;
}

.subtitle {
	margin-top: 8px;
	color: var(--muted);
}

.card-form {
	border: 1px solid var(--border);
	border-radius: 18px;
	background: rgba(255, 255, 255, 0.92);
	backdrop-filter: blur(6px);
	box-shadow: 0 18px 48px rgba(2, 6, 23, 0.10);
	overflow: hidden;
	position: relative;
}

.card-form::before {
	content: "";
	position: absolute;
	left: 0;
	top: 0;
	width: 100%;
	height: 5px;
	background: linear-gradient(90deg, var(--blue), var(--green));
	opacity: .95;
}

.card-body-pad {
	padding: 22px 20px 18px;
}

label {
	font-weight: 800;
	color: #1f2937;
	margin-bottom: 6px;
}

.form-control {
	border-radius: 12px;
	border-color: rgba(17, 24, 39, 0.14);
	padding: 10px 12px;
}

.form-control:focus {
	border-color: rgba(0, 124, 176, 0.50);
	box-shadow: 0 0 0 .25rem rgba(0, 124, 176, 0.15);
}

.hint {
	font-size: .9rem;
	color: var(--muted);
	margin-top: 6px;
}

.actions {
	display: flex;
	gap: 10px;
	align-items: center;
	justify-content: flex-end;
	padding: 0 20px 20px;
}

.btn {
	border-radius: 12px;
	font-weight: 900;
	padding: 10px 14px;
}

.btn-primary {
	background-color: var(--blue);
	border-color: var(--blue);
	box-shadow: 0 14px 26px rgba(0, 124, 176, 0.18);
}

.btn-primary:hover {
	background-color: #0076A8;
	border-color: #0076A8;
}

.alert {
	border-radius: 14px;
	border: 1px solid rgba(17, 24, 39, 0.10);
	box-shadow: 0 10px 24px rgba(2, 6, 23, 0.08);
}

@media ( min-width : 768px) {
	.grid-2 {
		display: grid;
		grid-template-columns: 1fr 1fr;
		gap: 14px;
	}
}
</style>
</head>

<body>
	<div class="page-wrap">
		<div class="container">
			<div class="shell">

				<div class="header dashboard-header">
				<div><h3 class="title">Add Flight</h3>
					<div class="subtitle">Create a new flight schedule and
						pricing.</div></div>
					<div>
						<a href="adminDashboard" class="btn btn-secondary"> Go to
							Dashboard </a>
					</div>
					
				</div>

				<c:if test="${not empty successMessage}">
					<div class="alert alert-success text-center">${successMessage}</div>
				</c:if>

				<c:if test="${not empty errorMessage}">
					<div class="alert alert-danger text-center">${errorMessage}</div>
				</c:if>

				<div class="card-form">
					<form:form modelAttribute="flight" action="addFlight" method="post">
						<div class="card-body-pad">

							<div class="mb-3">
								<label>Flight Number</label>
								<form:input path="flightNumber" class="form-control"
									required="true" />
								<div class="hint">Example: SW102</div>
								<form:errors path="flightNumber" cssClass="text-danger" />
							</div>

							<div class="grid-2">
								<div class="mb-3">
									<label>Source</label>
									<form:input path="source" class="form-control" required="true" />
									<form:errors path="source" cssClass="text-danger" />
								</div>

								<div class="mb-3">
									<label>Destination</label>
									<form:input path="destination" class="form-control"
										required="true" />
									<form:errors path="destination" cssClass="text-danger" />
								</div>
							</div>

							<div class="grid-2">
								<div class="mb-3">
									<label>Departure Time</label>
									<form:input type="time" path="departureTime"
										class="form-control" required="true" />
									<form:errors path="departureTime" cssClass="text-danger" />
								</div>

								<div class="mb-3">
									<label>Arrival Time</label>
									<form:input type="time" path="arrivalTime" class="form-control"
										required="true" />
									<form:errors path="arrivalTime" cssClass="text-danger" />
								</div>
							</div>

							<div class="grid-2">
								<div class="mb-3">
									<label>Capacity</label>
									<form:input type="number" path="capacity" class="form-control"
										required="true" min="1" />
									<div class="hint">Must be at least 1 seat.</div>
									<form:errors path="capacity" cssClass="text-danger" />

								</div>

								<div class="mb-3">
									<label>Price Per Seat</label>
									<form:input type="number" path="pricePerSeat"
										class="form-control" required="true" step="0.01" min="1" />
									<div class="hint">Use decimals (e.g., 199.99).</div>
									<form:errors path="pricePerSeat" cssClass="text-danger" />

								</div>
							</div>

						</div>

						<div class="actions">
							<button class="btn btn-primary" type="submit">Add Flight</button>
						</div>
					</form:form>
				</div>

			</div>
		</div>
	</div>
</body>
</html>

