<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Edit Inventory</title>
  <link rel="stylesheet" href="css/bootstrap.min.css" />
  <style>.page{max-width:800px;margin:24px auto;}</style>
</head>
<body>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>
<%@ include file="header.jsp" %>
<div class="page container">
  <h2 class="mb-3">Edit Inventory</h2>
  <%
    String pidStr = request.getParameter("productId");
    String widStr = request.getParameter("warehouseId");
    int productId = 0, warehouseId = 0;
    try { productId = Integer.parseInt(pidStr); } catch(Exception ignore){}
    try { warehouseId = Integer.parseInt(widStr); } catch(Exception ignore){}
    String message = null;
    int currentQty = 0;

    String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
    String uid = "sa";
    String pw = "304#sa#pw";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String qtyStr = request.getParameter("quantity");
      try {
        int newQty = Integer.parseInt(qtyStr);
        if (newQty < 0) throw new IllegalArgumentException("Quantity cannot be negative");
        try (Connection con = DriverManager.getConnection(url, uid, pw)) {
          // Try update
          try (PreparedStatement ps = con.prepareStatement("UPDATE productinventory SET quantity=? WHERE productId=? AND warehouseId=?")) {
            ps.setInt(1, newQty);
            ps.setInt(2, productId);
            ps.setInt(3, warehouseId);
            int rows = ps.executeUpdate();
            if (rows == 0) {
              // Fallback insert if row doesn't exist
              try (PreparedStatement ins = con.prepareStatement("INSERT INTO productinventory(productId, warehouseId, quantity) VALUES (?,?,?)")) {
                ins.setInt(1, productId);
                ins.setInt(2, warehouseId);
                ins.setInt(3, newQty);
                ins.executeUpdate();
              }
            }
          }
          message = "Inventory saved.";
        }
      } catch (Exception ex) {
        message = "Error: " + ex.getMessage();
      }
    }

    // Load current quantity
    try (Connection con = DriverManager.getConnection(url, uid, pw);
         PreparedStatement ps = con.prepareStatement("SELECT quantity FROM productinventory WHERE productId=? AND warehouseId=?")) {
      ps.setInt(1, productId);
      ps.setInt(2, warehouseId);
      try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) currentQty = rs.getInt(1);
      }
    } catch (SQLException ex) {
      message = (message==null?"":message+" ") + ("Load error: "+ex.getMessage());
    }
  %>
  <% if (message != null) { %>
    <div class="alert alert-info"><%= message %></div>
  <% } %>
  <form method="post" class="card p-3">
    <div class="mb-3">
      <label class="form-label">Product ID</label>
      <input type="number" name="productId" value="<%= productId %>" class="form-control" readonly />
    </div>
    <div class="mb-3">
      <label class="form-label">Warehouse ID</label>
      <input type="number" name="warehouseId" value="<%= warehouseId %>" class="form-control" readonly />
    </div>
    <div class="mb-3">
      <label class="form-label">Quantity</label>
      <input type="number" name="quantity" value="<%= currentQty %>" class="form-control" required />
    </div>
    <button type="submit" class="btn btn-primary">Save</button>
    <a href="admin_inventory.jsp" class="btn btn-outline-secondary ms-2">Back</a>
  </form>
</div>
</body>
</html>
