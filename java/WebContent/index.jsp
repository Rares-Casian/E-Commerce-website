<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1" />
	<title>3D Printing Time — Main Page</title>
	<link rel="stylesheet" href="css/bootstrap.min.css" />
	<style>
		body { background: #121a2f; color: #eaf0ff; font-family: Arial, Helvetica, sans-serif; }
		.hero { max-width: 720px; margin: 48px auto; padding: 28px; background: #1b243a; border-radius: 8px; box-shadow: 0 6px 18px rgba(0,0,0,0.25); border: 1px solid #3a4966; }
		.nav-btn { width: 100%; margin: 8px 0; }
		.muted { color: #8aa0c4; }
		.small-links { margin-top: 12px; }
		a { color: #8cbcff; }
		.btn-outline-primary { color: #8cbcff; border-color: #3a4966; }
		.btn-outline-primary:hover { background-color: #0d6efd; border-color: #0d6efd; color: #eaf0ff; }
		.btn-outline-secondary { color: #eaf0ff; border-color: #3a4966; }
		.btn-outline-secondary:hover { background-color: #2b344f; border-color: #2b344f; color: #eaf0ff; }
		.btn-outline-info { color: #8cbcff; border-color: #3a4966; }
		.btn-outline-info:hover { background-color: #0d6efd; border-color: #0d6efd; color: #eaf0ff; }
		@media(min-width:576px) { .nav-btn { width: 60%; } }
	</style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="hero text-center">
	<h1 class="display-6 mb-3">Welcome to 3D Printing Time</h1>

	<div class="d-flex flex-column align-items-center">
		<a href="login.jsp" class="btn btn-outline-primary btn-lg nav-btn">Login</a>
		<a href="register.jsp" class="btn btn-outline-secondary btn-lg nav-btn">Create Account</a>
		<a href="listprod.jsp" class="btn btn-outline-primary btn-lg nav-btn">Shop 3D Printers & Supplies</a>
		<a href="listorder.jsp" class="btn btn-outline-secondary btn-lg nav-btn">List All Orders</a>
		<a href="customer.jsp" class="btn btn-outline-secondary btn-lg nav-btn">Customer Info</a>
		<a href="admin.jsp" class="btn btn-outline-secondary btn-lg nav-btn">Administrators</a>
		<a href="logout.jsp" class="btn btn-link nav-btn">Log out</a>
	</div>

	<%
		String userName = (String) session.getAttribute("authenticatedUser");
		if (userName != null) {
			out.println("<h5 class=\"muted mt-3\">Signed in as: " + userName + "</h5>");
			out.println("<div class=\"mt-2\"><a href=\"editaccount.jsp\" class=\"btn btn-outline-info btn-lg nav-btn\">Edit My Account</a></div>");
		}
	%>

	<div class="small-links">
		<a href="ship.jsp?orderId=1" class="me-3">Test Ship orderId=1</a>
		<a href="ship.jsp?orderId=3">Test Ship orderId=3</a>
		<div class="mt-2"><a href="listorder.jsp?mine=1">View My Orders</a></div>
	</div>
</div>

</body>
</html>


