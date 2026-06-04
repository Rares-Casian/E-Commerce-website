<%@ page import="java.sql.*, java.util.Base64" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Upload Product Image</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:800px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <h2 class="mb-3">Upload Product Image (Base64)</h2>
  <p class="text-muted">Paste a Base64 image string (data URL or raw Base64). This updates the product image stored in the database.</p>
  <%
    String idStr = request.getParameter("id");
    int id = 0;
    String message = null;
    try { if (idStr != null) id = Integer.parseInt(idStr); } catch (Exception e) { id = 0; }
    if (id <= 0) { out.println("<div class='alert alert-warning'>Missing or invalid product id.</div>"); }

    if ("POST".equalsIgnoreCase(request.getMethod()) && id > 0) {
      String data = request.getParameter("base64");
      if (data != null) {
        // If data URL, strip header like: data:image/jpeg;base64,
        int comma = data.indexOf(",");
        String b64 = (comma >= 0) ? data.substring(comma+1) : data;
        try {
          byte[] bytes = Base64.getDecoder().decode(b64.trim());
          String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
          String uid = "sa";
          String pw = "304#sa#pw";
          try (Connection con = DriverManager.getConnection(url, uid, pw);
               PreparedStatement ps = con.prepareStatement("UPDATE product SET productImage=? WHERE productId=?")) {
            ps.setBytes(1, bytes);
            ps.setInt(2, id);
            ps.executeUpdate();
            message = "Image uploaded successfully.";
          }
        } catch (Exception ex) {
          message = "Error: " + ex.getMessage();
        }
      } else {
        message = "No data received.";
      }
    }
  %>
  <% if (message != null) { %>
    <div class="alert alert-info"><%= message %></div>
  <% } %>
  <form method="post" class="card p-3">
    <div class="mb-3">
      <label class="form-label">Product ID</label>
      <input type="number" name="id" value="<%= id %>" class="form-control" readonly />
    </div>
    <div class="mb-3">
      <label class="form-label">Base64 Image</label>
      <textarea name="base64" class="form-control" rows="6" placeholder="data:image/jpeg;base64,/9j/4AAQSkZJRgABAQ..." required></textarea>
    </div>
    <button type="submit" class="btn btn-primary">Upload Image</button>
    <a href="admin_edit_product.jsp?id=<%= id %>" class="btn btn-outline-secondary ms-2">Back</a>
    <a href="displayImage.jsp?id=<%= id %>" target="_blank" class="btn btn-outline-success ms-2">Preview Image</a>
  </form>
</div>
</body>
</html>
