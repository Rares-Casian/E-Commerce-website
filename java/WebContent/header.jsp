<%@ page import="java.sql.*" %>
<div style="position:sticky;top:0;z-index:1000;background:#f8f9fa;border-bottom:1px solid #ddd;padding:10px 12px;display:flex;gap:16px;align-items:center;">
	<a href="index.jsp" style="font-weight:bold;color:#0d6efd;text-decoration:none;">3D Printing Time</a>
	<span style="color:#6c757d;">|</span>
	<a href="listprod.jsp" style="color:#0d6efd;text-decoration:none;">Shop 3D Printing Gear</a>
	<a href="showcart.jsp" style="color:#0d6efd;text-decoration:none;">Cart</a>
	<a href="listorder.jsp" style="color:#0d6efd;text-decoration:none;">Orders</a>
	<a href="admin.jsp" style="color:#0d6efd;text-decoration:none;">Admin</a>
	<%
		String user = (String) session.getAttribute("authenticatedUser");
		if (user == null || user.trim().isEmpty()) {
	%>
			<a href="login.jsp" style="color:#0d6efd;text-decoration:none;">Login</a>
			<a href="register.jsp" style="color:#0d6efd;text-decoration:none;">Register</a>
	<%
		} else {
	%>
			<a href="editaccount.jsp" style="color:#0d6efd;text-decoration:none;">My Account</a>
			<a href="logout.jsp" style="color:#0d6efd;text-decoration:none;">Logout</a>
	<%
		}
	%>
</div>
