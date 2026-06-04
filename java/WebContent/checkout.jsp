<!DOCTYPE html>
<html>
<head>
	<title>3D Printing Time — Checkout</title>
	<link rel="stylesheet" href="css/bootstrap.min.css" />
	<style>
		body { background: #121a2f; color: #eaf0ff; margin: 0; font-family: Arial, sans-serif; }
		.container { max-width: 720px; margin: 40px auto; }
		.card { background-color: #1b243a; color: #eaf0ff; border: 1px solid #3a4966; }
		.card-header { background-color: #233048; }
		label { font-weight: 600; }
		.btn-primary { background-color: #0d6efd; border-color: #0d6efd; }
		.btn-primary:hover { background-color: #0b5ed7; border-color: #0b5ed7; }
		.btn-secondary { background-color: #2b344f; border-color: #2b344f; color: #eaf0ff; }
		a { color: #8cbcff; text-decoration: none; }
	</style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="container">
	<div class="card">
		<div class="card-header text-white">Checkout</div>
		<div class="card-body">
			<h5 class="card-title">Enter your customer ID and password</h5>
			<form method="get" action="order.jsp">
				<div class="mb-3">
					<label for="customerId" class="form-label">Customer ID</label>
					<input type="text" id="customerId" name="customerId" class="form-control" placeholder="e.g., 1001" required>
				</div>
				<div class="mb-3">
					<label for="password" class="form-label">Password</label>
					<input type="password" id="password" name="password" class="form-control" required>
				</div>
				<div class="d-flex gap-2">
					<button type="submit" class="btn btn-primary">Submit</button>
					<button type="reset" class="btn btn-secondary">Reset</button>
					<a href="showcart.jsp" class="btn btn-link">Back to Cart</a>
				</div>
			</form>
		</div>
	</div>
</div>

</body>
</html>

