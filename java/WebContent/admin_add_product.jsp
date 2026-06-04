<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Add Product</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:700px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <h2 class="mb-3">Add Product</h2>
  <%
    request.setCharacterEncoding("UTF-8");
    String method = request.getMethod();
    String message = null;
    if ("POST".equalsIgnoreCase(method)) {
      String name = request.getParameter("name");
      String priceStr = request.getParameter("price");
      String img = request.getParameter("imageUrl");
      if (name != null && priceStr != null && name.trim().length() > 0) {
        try {
          double price = Double.parseDouble(priceStr);
          String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
          String uid = "sa";
          String pw = "304#sa#pw";
          String sql = "INSERT INTO product(productName, productPrice, productImageURL) VALUES (?,?,?)";
          try (Connection con = DriverManager.getConnection(url, uid, pw);
               PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setString(3, img);
            ps.executeUpdate();
            message = "Product added successfully.";
          }
        } catch (Exception ex) {
          message = "Error: " + ex.getMessage();
        }
      } else {
        message = "Name and price are required.";
      }
    }
  %>
  <% if (message != null) { %>
    <div class="alert alert-info"><%= message %></div>
  <% } %>
  <form method="post" class="card p-3">
    <div class="mb-3">
      <label class="form-label">Name</label>
      <input type="text" name="name" class="form-control" required />
    </div>
    <div class="mb-3">
      <label class="form-label">Price</label>
      <input type="number" step="0.01" name="price" class="form-control" required />
    </div>
    <div class="mb-3">
      <label class="form-label">Image URL (optional)</label>
      <input type="text" name="imageUrl" class="form-control" />
    </div>
    <button type="submit" class="btn btn-primary">Add Product</button>
    <a href="admin_products.jsp" class="btn btn-outline-secondary ms-2">Back</a>
  </form>
</div>
</body>
</html>
