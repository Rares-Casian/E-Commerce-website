<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Edit Product</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:700px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <h2 class="mb-3">Edit Product</h2>
  <%
    request.setCharacterEncoding("UTF-8");
    String idStr = request.getParameter("id");
    int id = idStr!=null?Integer.parseInt(idStr):0;
    String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
    String uid = "sa";
    String pw = "304#sa#pw";
    String message = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String name = request.getParameter("name");
      String priceStr = request.getParameter("price");
      String img = request.getParameter("imageUrl");
      try (Connection con = DriverManager.getConnection(url, uid, pw);
           PreparedStatement ps = con.prepareStatement("UPDATE product SET productName=?, productPrice=?, productImageURL=? WHERE productId=?")) {
        ps.setString(1, name);
        ps.setDouble(2, Double.parseDouble(priceStr));
        ps.setString(3, img);
        ps.setInt(4, id);
        ps.executeUpdate();
        message = "Product updated.";
      } catch (Exception ex) {
        message = "Error: " + ex.getMessage();
      }
    }

    String name = ""; double price = 0.0; String img = "";
    try (Connection con = DriverManager.getConnection(url, uid, pw);
         PreparedStatement ps = con.prepareStatement("SELECT productName, productPrice, productImageURL FROM product WHERE productId=?")) {
      ps.setInt(1, id);
      try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) { name = rs.getString(1); price = rs.getDouble(2); img = rs.getString(3); }
      }
    } catch (SQLException ex) { message = "Error: "+ex.getMessage(); }
  %>
  <% if (message != null) { %>
    <div class="alert alert-info"><%= message %></div>
  <% } %>
  <form method="post" class="card p-3">
    <div class="mb-3">
      <label class="form-label">Name</label>
      <input type="text" name="name" value="<%= name %>" class="form-control" required />
    </div>
    <div class="mb-3">
      <label class="form-label">Price</label>
      <input type="number" step="0.01" name="price" value="<%= price %>" class="form-control" required />
    </div>
    <div class="mb-3">
      <label class="form-label">Image URL (optional)</label>
      <input type="text" name="imageUrl" value="<%= img==null?"":img %>" class="form-control" />
    </div>
    <button type="submit" class="btn btn-primary">Save Changes</button>
    <a href="admin_products.jsp" class="btn btn-outline-secondary ms-2">Back</a>
  </form>
  <div class="card mt-3 p-3">
    <div class="d-flex align-items-center justify-content-between">
      <div>
        <h5 class="mb-1">Product Image</h5>
        <p class="mb-2 text-muted">Upload an image to the database or preview the current one.</p>
        <a class="btn btn-outline-primary me-2" href="admin_upload_image.jsp?id=<%= id %>">Upload Image (Base64)</a>
        <a class="btn btn-outline-success" href="displayImage.jsp?id=<%= id %>" target="_blank">Preview</a>
      </div>
    </div>
  </div>
</div>
</body>
</html>
