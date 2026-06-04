<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Edit Account</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <style>
    body { background: #121a2f; color: #eaf0ff; margin: 0; }
    .card { max-width: 720px; margin: 30px auto; background-color: #1b243a; color: #eaf0ff; }
    .card-header { background-color: #233048 !important; }
    a { color: #8cbcff; }
  </style>
</head>
<body>
<%@ include file="header.jsp" %>
<div class="card">
  <div class="card-header bg-primary text-white">Edit Account Information</div>
  <div class="card-body">
<%
String sessionUser = (String) session.getAttribute("authenticatedUser");
if(sessionUser == null){
  out.println("<div class='alert alert-warning'>Please log in to edit your account.</div>");
  out.println("<a class='btn btn-secondary' href='login.jsp'>Login</a>");
} else {
  String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
  String uid = "sa";
  String pw = "304#sa#pw";
  try(Connection con = DriverManager.getConnection(url, uid, pw)){
    PreparedStatement pst = con.prepareStatement("SELECT * FROM customer WHERE userid=?");
    pst.setString(1, sessionUser);
    ResultSet rs = pst.executeQuery();
    if(rs.next()){
%>
      <form method="post" action="updateaccount.jsp">
        <input type="hidden" name="userid" value="<%= rs.getString("userid") %>">
        <div class="row g-3">
          <div class="col-md-6"><label class="form-label">First Name</label>
            <input class="form-control" name="firstName" value="<%= rs.getString("firstName") %>" required></div>
          <div class="col-md-6"><label class="form-label">Last Name</label>
            <input class="form-control" name="lastName" value="<%= rs.getString("lastName") %>" required></div>
        </div>
        <div class="mb-3"><label class="form-label">Email</label>
          <input class="form-control" value="<%= rs.getString("email") %>" disabled>
        </div>
        <div class="mb-3"><label class="form-label">Phone</label>
          <input class="form-control" name="phonenum" value="<%= rs.getString("phonenum") %>">
        </div>
        <div class="mb-3"><label class="form-label">Address</label>
          <input class="form-control" name="address" value="<%= rs.getString("address") %>" required>
        </div>
        <div class="row g-3">
          <div class="col-md-4"><label class="form-label">City</label>
            <input class="form-control" name="city" value="<%= rs.getString("city") %>" required></div>
          <div class="col-md-4"><label class="form-label">State/Prov</label>
            <input class="form-control" name="state" value="<%= rs.getString("state") %>" required></div>
          <div class="col-md-4"><label class="form-label">Postal Code</label>
            <input class="form-control" name="postalCode" value="<%= rs.getString("postalCode") %>" required></div>
        </div>
        <hr>
        <div class="mb-3"><label class="form-label">Change Password</label>
          <input type="password" class="form-control" name="currentPassword" placeholder="Current password">
        </div>
        <div class="row g-3">
          <div class="col-md-6"><input type="password" class="form-control" name="newPassword" placeholder="New password"></div>
          <div class="col-md-6"><input type="password" class="form-control" name="confirm" placeholder="Confirm new password"></div>
        </div>
        <div class="mt-3">
          <button class="btn btn-success" type="submit">Save Changes</button>
          <a class="btn btn-secondary" href="customer.jsp">Cancel</a>
        </div>
      </form>
<%
    } else {
      out.println("<div class='alert alert-danger'>Account not found.</div>");
    }
    rs.close();
    pst.close();
  } catch(SQLException ex){
    out.println("<div class='alert alert-danger'>Database Error: " + ex + "</div>");
  }
}
%>
  </div>
</div>
</body>
</html>