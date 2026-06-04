<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Delete Product</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:700px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <h2 class="mb-3">Delete Product</h2>
  <%
    String idStr = request.getParameter("id");
    int id = idStr!=null?Integer.parseInt(idStr):0;

    String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
    String uid = "sa";
    String pw = "304#sa#pw";

    String message = null;
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try (Connection con = DriverManager.getConnection(url, uid, pw);
           PreparedStatement ps = con.prepareStatement("DELETE FROM product WHERE productId=?")) {
        ps.setInt(1, id);
        ps.executeUpdate();
        message = "Product deleted.";
      } catch (Exception ex) {
        message = "Error: " + ex.getMessage();
      }
    }
  %>
  <% if (message != null) { %>
    <div class="alert alert-info"><%= message %></div>
  <% } %>
  <form method="post" class="card p-3">
    <p>Are you sure you want to delete product ID <strong><%= id %></strong>?</p>
    <button type="submit" class="btn btn-danger">Delete</button>
    <a href="admin_products.jsp" class="btn btn-outline-secondary ms-2">Cancel</a>
  </form>
</div>
</body>
</html>
