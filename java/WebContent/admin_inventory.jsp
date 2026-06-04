<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Manage Inventory</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:1100px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Inventory by Warehouse</h2>
    <a href="admin.jsp" class="btn btn-outline-secondary">Back to Admin</a>
  </div>
  <table class="table table-striped table-bordered">
    <thead>
      <tr>
        <th>Product ID</th>
        <th>Product Name</th>
        <th>Warehouse ID</th>
        <th>Quantity</th>
        <th>Actions</th>
      </tr>
    </thead>
    <tbody>
    <%
      String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
      String uid = "sa";
      String pw = "304#sa#pw";
      String sql = "SELECT p.productId, p.productName, pi.warehouseId, pi.quantity FROM product p JOIN productinventory pi ON p.productId = pi.productId ORDER BY p.productId, pi.warehouseId";
      try (Connection con = DriverManager.getConnection(url, uid, pw);
           Statement stmt = con.createStatement();
           ResultSet rs = stmt.executeQuery(sql)) {
        while (rs.next()) {
          int pid = rs.getInt(1);
          String name = rs.getString(2);
          int wid = rs.getInt(3);
          int qty = rs.getInt(4);
          out.println("<tr>");
          out.println("<td>"+pid+"</td>");
          out.println("<td>"+name+"</td>");
          out.println("<td>"+wid+"</td>");
          out.println("<td>"+qty+"</td>");
          out.println("<td><a class='btn btn-sm btn-outline-primary' href='admin_edit_inventory.jsp?productId="+pid+"&warehouseId="+wid+"'>Edit</a></td>");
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
