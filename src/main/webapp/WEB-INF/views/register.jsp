<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Sign Up</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(to right, #4e73df, #1cc88a);
}

.card {
	border-radius: 15px;
}
</style>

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

					<li class="nav-item"><a class="nav-link" href="login">Login</a>
					</li>

					<li class="nav-item"><a class="nav-link active"
						href="register">Sign Up</a></li>

				</ul>

			</div>
		</div>

	</nav>

	<!-- Register Form -->

	<div
		class="container d-flex justify-content-center align-items-center vh-100">

		<div class="card shadow p-4" style="width: 400px">

			<h3 class="text-center mb-4">Create Account</h3>

			<c:if test="${not empty errorMessage}">
				<div class="alert alert-danger text-center">${errorMessage}</div>
			</c:if>

			<form:form modelAttribute="user" action="register" method="post">

				<div class="mb-3">

					<label class="form-label">Email</label>
					<form:input path="email" type="email" class="form-control" />
					<form:errors path="email" cssClass="text-danger" />

				</div>

				<div class="mb-3">

					<label class="form-label">Password</label>
					<form:password path="password" class="form-control" />
					<form:errors path="password" cssClass="text-danger" />

				</div>

				<%--  <form:hidden  path="role" value="USER"/> --%>

				<button type="submit" class="btn btn-primary w-100">Sign Up</button>

				<p class="text-center mt-3">

					Already have an account? <a href="login">Login</a>

				</p>

			</form:form>

		</div>

	</div>

</body>
</html>