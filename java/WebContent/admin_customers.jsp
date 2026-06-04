<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>All Customers</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>
    .page { max-width: 1100px; margin: 24px auto; }
  </style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>

<div class="page container">
  <div class="card shadow-sm">
    <div class="card-body">
      <h2 class="mb-3">All Customers</h2>
      <table class="table table-striped table-bordered">
        <thead>
          <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>City</th>
            <th>Country</th>
            <th>UserID</th>
          </tr>
        </thead>
        <tbody>
        <%
          String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
          String uid = "sa";
          String pw = "304#sa#pw";
          String sql = "SELECT customerId, firstName, lastName, email, city, country, userid FROM customer";
          try (Connection con = DriverManager.getConnection(url, uid, pw);
               Statement stmt = con.createStatement();
               ResultSet rst = stmt.executeQuery(sql)) {
            while (rst.next()) {
              out.println("<tr>");
              out.println("<td>" + rst.getInt("customerId") + "</td>");
              out.println("<td>" + rst.getString("firstName") + "</td>");
              out.println("<td>" + rst.getString("lastName") + "</td>");
              out.println("<td>" + rst.getString("email") + "</td>");
              out.println("<td>" + rst.getString("city") + "</td>");
              out.println("<td>" + rst.getString("country") + "</td>");
              out.println("<td>" + rst.getString("userid") + "</td>");
              out.println("</tr>");
            }
          } catch (SQLException ex) {
            out.println("<tr><td colspan='7' class='text-danger'>" + ex + "</td></tr>");
          }
        %>
        </tbody>
      </table>
      <div class="mt-2"><a href="admin.jsp" class="btn btn-outline-secondary">Back to Admin</a></div>
    </div>
  </div>
</div>
</body>
</html>
