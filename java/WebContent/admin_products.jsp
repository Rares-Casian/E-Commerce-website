<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Manage Products</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:1100px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Products</h2>
    <a href="admin_add_product.jsp" class="btn btn-primary">Add New Product</a>
  </div>
  <table class="table table-striped table-bordered">
    <thead>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Price</th>
        <th>Image URL</th>
        <th>Actions</th>
      </tr>
    </thead>
    <tbody>
    <%
      String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
      String uid = "sa";
      String pw = "304#sa#pw";
      String sql = "SELECT productId, productName, productPrice, productImageURL FROM product";
      try (Connection con = DriverManager.getConnection(url, uid, pw);
           Statement stmt = con.createStatement();
           ResultSet rst = stmt.executeQuery(sql)) {
        while (rst.next()) {
          int pid = rst.getInt("productId");
          String name = rst.getString("productName");
          double price = rst.getDouble("productPrice");
          String img = rst.getString("productImageURL");
          out.println("<tr>");
          out.println("<td>"+pid+"</td>");
          out.println("<td>"+name+"</td>");
          out.println("<td>"+price+"</td>");
          out.println("<td>"+(img==null?"":img)+"</td>");
          out.println("<td>"+
                      "<a class='btn btn-sm btn-outline-secondary me-1' href='admin_edit_product.jsp?id="+pid+"'>Edit</a>"+
                      "<a class='btn btn-sm btn-outline-danger' href='admin_delete_product.jsp?id="+pid+"'>Delete</a>"+
                      "</td>");
          out.println("</tr>");
        }
      } catch (SQLException ex) {
        out.println("<tr><td colspan='5' class='text-danger'>"+ex+"</td></tr>");
      }
    %>
    </tbody>
  </table>
  <div class="mt-2"><a href="admin.jsp" class="btn btn-outline-secondary">Back to Admin</a></div>
</div>
</body>
</html>
