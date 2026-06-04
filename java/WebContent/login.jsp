
<!DOCTYPE html>
<html>
<head>
		<meta charset="utf-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1" />
		<title>Login Screen</title>
		<link rel="stylesheet" href="css/bootstrap.min.css" />
		<style>
			body { background: #121a2f; color: #eaf0ff; font-family: Arial, Helvetica, sans-serif; }
			.login-card { max-width: 460px; margin: 64px auto; }
			.card { background-color: #1b243a; color: #eaf0ff; border: 1px solid #3a4966; }
			.card-title { color: #eaf0ff; }
			.form-label { text-align: right; }
			.btn-primary { background-color: #0d6efd; border-color: #0d6efd; }
			.btn-primary:hover { background-color: #0b5ed7; border-color: #0b5ed7; }
		</style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="login-card container">
	<div class="card shadow-sm">
		<div class="card-body">
			<h3 class="card-title text-center mb-3">Please Login to System</h3>

			<%
			// Print prior error login message if present
			if (session.getAttribute("loginMessage") != null)
					out.println("<p class='text-danger text-center'>"+session.getAttribute("loginMessage").toString()+"</p>");
			%>

			<form name="MyForm" method="post" action="validateLogin.jsp" class="mt-3">
				<div class="mb-3 row">
					<label class="col-sm-4 col-form-label text-end">Username:</label>
					<div class="col-sm-8"><input type="text" name="username" size="30" maxlength="30" class="form-control" placeholder="Enter your username (userid)" /></div>
				</div>

				<div class="mb-3 row">
					<label class="col-sm-4 col-form-label text-end">Password:</label>
					<div class="col-sm-8"><input type="password" name="password" size="30" maxlength="30" class="form-control" placeholder="Enter your password" /></div>
				</div>

				<div class="text-center">
					<input class="btn btn-primary" type="submit" name="Submit2" value="Log In" />
				</div>
			</form>
		</div>
	</div>
</div>

</body>
</html>

