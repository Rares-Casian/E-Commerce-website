<!DOCTYPE html>
<html>
<head>
<title>Customer Page</title>
</head>
<body>

<%@ include file="header.jsp" %>

<%@ include file="auth.jsp"%>
<%@ page import="java.text.NumberFormat" %>
<%@ include file="jdbc.jsp" %>

<%
	String userName = (String) session.getAttribute("authenticatedUser");
%>

<%
String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";

// TODO: Print Customer information
String sql = "SELECT * FROM Customer WHERE userid = ?";

try(Connection con = DriverManager.getConnection(url,uid,pw);)
{
	PreparedStatement pst = con.prepareStatement(sql);
	pst.setString(1, userName);
	ResultSet rst = pst.executeQuery();


			out.println("<h2>Customer Profile</h2>");
	if(rst.next())
	{		
			out.println("<table border='1' cellpadding='10'>");
			out.println("<tr><td><b>Id</b></td><td>" + rst.getString("customerId") + "</td></tr>");
            out.println("<tr><td><b>First Name</b></td><td>" + rst.getString("firstName") + "</td></tr>");
            out.println("<tr><td><b>Last Name</b></td><td>" + rst.getString("lastName") + "</td></tr>");
            out.println("<tr><td><b>Email</b></td><td>" + rst.getString("email") + "</td></tr>");
            out.println("<tr><td><b>Phone</b></td><td>" + rst.getString("phonenum") + "</td></tr>");
            out.println("<tr><td><b>Address</b></td><td>" + rst.getString("address") + "</td></tr>");
            out.println("<tr><td><b>City</b></td><td>" + rst.getString("city") + "</td></tr>");
            out.println("<tr><td><b>State</b></td><td>" + rst.getString("state") + "</td></tr>");
            out.println("<tr><td><b>Postal Code</b></td><td>" + rst.getString("postalCode") + "</td></tr>");
            out.println("<tr><td><b>Country</b></td><td>" + rst.getString("country") + "</td></tr>");
            out.println("<tr><td><b>User ID</b></td><td>" + rst.getString("userid") + "</td></tr>");
			out.println("</table>");

	}


	

	// Make sure to close connection
	pst.close();
	rst.close();


}
catch(SQLException e)
{
	out.println(e);
}


%>

</body>
</html>

