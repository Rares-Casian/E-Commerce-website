<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8" %>
<!DOCTYPE html>
<html>
<head>
  <title>3D Printing Time - Create Account</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <style>
    body { background: #121a2f; color: #eaf0ff; }
    .card { max-width: 720px; margin: 30px auto; }
    .form-text { color: #ffc; }
  </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="card">
  <div class="card-header bg-primary text-white">Create Your Account</div>
  <div class="card-body">
    <form method="post" action="saveaccount.jsp" onsubmit="return validateForm();">
      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label">First Name</label>
          <input class="form-control" name="firstName" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Last Name</label>
          <input class="form-control" name="lastName" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Email</label>
          <input class="form-control" name="email" type="email" required>
          <div class="form-text">We’ll never share your email.</div>
        </div>
        <div class="col-md-6">
          <label class="form-label">Phone</label>
          <input class="form-control" name="phonenum" placeholder="123-456-7890">
        </div>
        <div class="col-md-8">
          <label class="form-label">Address</label>
          <input class="form-control" name="address" required>
        </div>
        <div class="col-md-4">
          <label class="form-label">City</label>
          <input class="form-control" name="city" required>
        </div>
        <div class="col-md-4">
          <label class="form-label">State/Province</label>
          <input class="form-control" name="state" required>
        </div>
        <div class="col-md-4">
          <label class="form-label">Postal Code</label>
          <input class="form-control" name="postalCode" required>
        </div>
        <div class="col-md-4">
          <label class="form-label">Country</label>
          <input class="form-control" name="country" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Username</label>
          <input class="form-control" name="userid" minlength="4" maxlength="20" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Password</label>
          <input class="form-control" name="password" type="password" minlength="8" maxlength="30" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Confirm Password</label>
          <input class="form-control" name="confirm" type="password" minlength="8" maxlength="30" required>
        </div>
      </div>
      <div class="mt-3">
        <button class="btn btn-success" type="submit">Create Account</button>
        <a href="login.jsp" class="btn btn-secondary">Back to Login</a>
      </div>
    </form>
  </div>
</div>

<script>
function validateForm(){
  const pwd = document.querySelector('[name=password]').value;
  const confirm = document.querySelector('[name=confirm]').value;
  if(pwd !== confirm){
    alert('Passwords do not match.');
    return false;
  }
  // Simple email pattern; HTML type=email also helps
  const email = document.querySelector('[name=email]').value;
  const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if(!re.test(email)){
    alert('Please enter a valid email address.');
    return false;
  }
  return true;
}
</script>
</body>
</html>