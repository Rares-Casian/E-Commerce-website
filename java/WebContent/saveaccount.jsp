<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8" %>
<!DOCTYPE html>
<html>
<head>
  <title>Create Account - Save</title>
  <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
<%@ include file="header.jsp" %>
<div class="container" style="margin-top:20px;">
<%
request.setCharacterEncoding("UTF-8");
String firstName = request.getParameter("firstName");
String lastName = request.getParameter("lastName");
String email = request.getParameter("email");
String phonenum = request.getParameter("phonenum");
String address = request.getParameter("address");
String city = request.getParameter("city");
String state = request.getParameter("state");
String postalCode = request.getParameter("postalCode");
String country = request.getParameter("country");
String userid = request.getParameter("userid");
String password = request.getParameter("password");
String confirm = request.getParameter("confirm");

if(firstName==null||lastName==null||email==null||address==null||city==null||state==null||postalCode==null||country==null||userid==null||password==null||confirm==null){
  out.println("<div class='alert alert-danger'>Missing required fields.</div>");
} else if(!password.equals(confirm)){
  out.println("<div class='alert alert-danger'>Passwords do not match.</div>");
} else {
  String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
  String uid = "sa";
  String pw = "304#sa#pw";
  try(Connection con = DriverManager.getConnection(url, uid, pw)){
    // Check duplicates by userid or email
    try(PreparedStatement chk = con.prepareStatement("SELECT COUNT(*) FROM customer WHERE userid=? OR email=?")){
      chk.setString(1, userid);
      chk.setString(2, email);
      ResultSet rs = chk.executeQuery();
      rs.next();
      if(rs.getInt(1) > 0){
        out.println("<div class='alert alert-warning'>An account with that username or email already exists.</div>");
        out.println("<a class='btn btn-secondary' href='register.jsp'>Back</a>");
      } else {
        String ins = "INSERT INTO customer(firstName,lastName,email,phonenum,address,city,state,postalCode,country,userid,password) VALUES (?,?,?,?,?,?,?,?,?,?,?)";
        try(PreparedStatement pst = con.prepareStatement(ins)){
          pst.setString(1, firstName);
          pst.setString(2, lastName);
          pst.setString(3, email);
          pst.setString(4, phonenum);
          pst.setString(5, address);
          pst.setString(6, city);
          pst.setString(7, state);
          pst.setString(8, postalCode);
          pst.setString(9, country);
          pst.setString(10, userid);
          pst.setString(11, password);
          pst.executeUpdate();
        }
        out.println("<div class='alert alert-success'>Account created successfully. You can now log in.</div>");
        out.println("<a class='btn btn-primary' href='login.jsp'>Go to Login</a>");
      }
    }
  } catch(SQLException ex){
    out.println("<div class='alert alert-danger'>Database Error: " + ex + "</div>");
    out.println("<a class='btn btn-secondary' href='register.jsp'>Back</a>");
  }
}
%>
</div>
</body>
</html>