<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Manage Orders</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:1100px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Manage Orders</h2>
    <a href="admin.jsp" class="btn btn-outline-secondary">Back to Admin</a>
  </div>
  <table class="table table-striped table-bordered">
    <thead>
      <tr>
        <th>Order ID</th>
        <th>Date</th>
        <th>Customer ID</th>
        <th>Total</th>
        <th>Actions</th>
      </tr>
    </thead>
    <tbody>
    <%
      String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
      String uid = "sa";
      String pw = "304#sa#pw";
      String sql = "SELECT orderId, orderDate, customerId, totalAmount FROM ordersummary ORDER BY orderDate DESC";
      try (Connection con = DriverManager.getConnection(url, uid, pw);
           Statement stmt = con.createStatement();
           ResultSet rs = stmt.executeQuery(sql)) {
        while (rs.next()) {
          int oid = rs.getInt("orderId");
          Timestamp dt = rs.getTimestamp("orderDate");
          int cid = rs.getInt("customerId");
          double tot = rs.getDouble("totalAmount");
          out.println("<tr>");
          out.println("<td>"+oid+"</td>");
          out.println("<td>"+dt+"</td>");
          out.println("<td>"+cid+"</td>");
          out.println("<td>"+tot+"</td>");
          out.println("<td>"+
                      "<a class='btn btn-sm btn-primary me-2' href='ship.jsp?orderId="+oid+"'>Ship Order</a>"+
                      "</td>");
          out.println("</tr>");
        }
      } catch (SQLException ex) {
        out.println("<tr><td colspan='5' class='text-danger'>"+ex+"</td></tr>");
      }
    %>
    </tbody>
  </table>
</div>
</body>
</html>
