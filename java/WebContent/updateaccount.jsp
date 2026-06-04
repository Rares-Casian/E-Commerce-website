<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Update Account</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div class="container" style="margin-top:20px;">
<%
String sessionUser = (String) session.getAttribute("authenticatedUser");
if(sessionUser == null){
  out.println("<div class='alert alert-warning'>Please log in to update your account.</div>");
  out.println("<a class='btn btn-secondary' href='login.jsp'>Login</a>");
} else {
  request.setCharacterEncoding("UTF-8");
  String userid = request.getParameter("userid");
  String firstName = request.getParameter("firstName");
  String lastName = request.getParameter("lastName");
  String phonenum = request.getParameter("phonenum");
  String address = request.getParameter("address");
  String city = request.getParameter("city");
  String state = request.getParameter("state");
  String postalCode = request.getParameter("postalCode");
  String currentPassword = request.getParameter("currentPassword");
  String newPassword = request.getParameter("newPassword");
  String confirm = request.getParameter("confirm");

  if(userid==null || !userid.equals(sessionUser)){
    out.println("<div class='alert alert-danger'>Invalid request.</div>");
  } else {
    String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
    String uid = "sa";
    String pw = "304#sa#pw";
    try(Connection con = DriverManager.getConnection(url, uid, pw)){
      // Update profile fields
      try(PreparedStatement pst = con.prepareStatement(
        "UPDATE customer SET firstName=?, lastName=?, phonenum=?, address=?, city=?, state=?, postalCode=? WHERE userid=?")){
        pst.setString(1, firstName);
        pst.setString(2, lastName);
        pst.setString(3, phonenum);
        pst.setString(4, address);
        pst.setString(5, city);
        pst.setString(6, state);
        pst.setString(7, postalCode);
        pst.setString(8, userid);
        pst.executeUpdate();
      }

      // Optionally update password if provided
      if(newPassword != null && !newPassword.isEmpty()){
        if(confirm == null || !newPassword.equals(confirm)){
          out.println("<div class='alert alert-danger'>New passwords do not match.</div>");
          out.println("<a class='btn btn-secondary' href='editaccount.jsp'>Back</a>");
          return;
        }
        // verify current password
        try(PreparedStatement chk = con.prepareStatement("SELECT password FROM customer WHERE userid=?")){
          chk.setString(1, userid);
          ResultSet rs = chk.executeQuery();
          if(rs.next()){
            String existing = rs.getString(1);
            if(existing != null && existing.equals(currentPassword)){
              try(PreparedStatement up = con.prepareStatement("UPDATE customer SET password=? WHERE userid=?")){
                up.setString(1, newPassword);
                up.setString(2, userid);
                up.executeUpdate();
              }
              out.println("<div class='alert alert-success'>Password updated.</div>");
            } else {
              out.println("<div class='alert alert-danger'>Current password is incorrect.</div>");
              out.println("<a class='btn btn-secondary' href='editaccount.jsp'>Back</a>");
              return;
            }
          }
          rs.close();
        }
      }

      out.println("<div class='alert alert-success'>Account details updated.</div>");
      out.println("<a class='btn btn-primary' href='customer.jsp'>Go to Account</a>");
    } catch(SQLException ex){
      out.println("<div class='alert alert-danger'>Database Error: " + ex + "</div>");
      out.println("<a class='btn btn-secondary' href='editaccount.jsp'>Back</a>");
    }
  }
}
%>
</div>
</body>
</html>