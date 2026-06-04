<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Iterator" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.Date" %>
<%@ include file="jdbc.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>3D Printing Time — Shipment Processing</title>
<link rel="stylesheet" href="css/bootstrap.min.css" />
<style>
	body { background: #ffffff; color: #243746; font-family: Arial, sans-serif; margin: 0; }
	.container { max-width: 900px; margin: 32px auto; }
	.card { background-color: #ffffff; color: #243746; border: 1px solid #dee2e6; }
	.card-header { background-color: #f8f9fa; }
	h2, h3 { color: #243746; }
	a { color: #0d6efd; }
	.btn-primary { background-color: #0d6efd; border-color: #0d6efd; }
	.btn-primary:hover { background-color: #0b5ed7; border-color: #0b5ed7; }
</style>
</head>
<body>
        
<%@ include file="header.jsp" %>

<div class="container">
	<div class="card">
		<div class="card-header text-white">Shipment Processing</div>
		<div class="card-body">
<%
	String orderId = request.getParameter("orderId");
	if(orderId == null)
	{
		out.println("<p>No order Id provided</p>");
		return;
	}
          
	String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
	String uid = "sa";
	String pw = "304#sa#pw";

	try(Connection con = DriverManager.getConnection(url,uid,pw);)
	{
		String sql = "SELECT * FROM ordersummary WHERE orderId = ?";
		PreparedStatement pst = con.prepareStatement(sql);
		pst.setString(1, orderId);

		ResultSet rst = pst.executeQuery();

		if(!rst.next())
		{
				out.println("<p>Order Id not found</p>");
				return;
		}


		con.setAutoCommit(false);

		String sql1 = "SELECT productId, quantity FROM orderproduct WHERE orderId = ?";
		PreparedStatement pst1 = con.prepareStatement(sql1);
		pst1.setString(1, orderId);  
		ResultSet rst2 = pst1.executeQuery();

		
		ArrayList<Map<String, Integer>> itemsList = new ArrayList<>();
		while(rst2.next()) {
		Map<String, Integer> item = new HashMap<>();
		item.put("productId", rst2.getInt("productId"));
		item.put("quantity", rst2.getInt("quantity"));
		itemsList.add(item);
}




		String insertShipmentSql = "INSERT INTO shipment (shipmentDate, shipmentDesc, warehouseId) VALUES (?, ?, ?)";
		PreparedStatement pstShipment = con.prepareStatement(insertShipmentSql, Statement.RETURN_GENERATED_KEYS);
		pstShipment.setTimestamp(1, new java.sql.Timestamp(new java.util.Date().getTime())); 
		pstShipment.setString(2, "Order shipment for orderId " + orderId);
		pstShipment.setInt(3, 1); // warehouse 1
		pstShipment.executeUpdate();

		ResultSet shipmentKeys = pstShipment.getGeneratedKeys();
		int shipmentId = 0;
		if(shipmentKeys.next()) 
		{
			shipmentId = shipmentKeys.getInt(1);
		}


		boolean sufficientStock = true;
		int productId = 0; 

		for(Map<String, Integer> item : itemsList) {
			productId = item.get("productId");
			int orderQty = item.get("quantity");

			String checkInventorySql = "SELECT quantity FROM productinventory WHERE productId = ? AND warehouseId = 1";
			PreparedStatement pstCheck = con.prepareStatement(checkInventorySql);
			pstCheck.setInt(1, productId);
			ResultSet rsInv = pstCheck.executeQuery();

			int prevQty = 0;

			if(rsInv.next()) 
			{
				prevQty = rsInv.getInt("quantity");
				if(prevQty < orderQty) 
				{
					sufficientStock = false;
					break;
				}
			} else 
			{
				sufficientStock = false;
				break;
			}

			String updateInventorySql = "UPDATE productinventory SET quantity = quantity - ? WHERE productId = ? AND warehouseId = 1";
			PreparedStatement pstUpdate = con.prepareStatement(updateInventorySql);
			pstUpdate.setInt(1, orderQty);
			pstUpdate.setInt(2, productId);
			pstUpdate.executeUpdate();

			int newQty = prevQty - orderQty;
			out.println("<h2> Order product: " + productId + " Qty: " + orderQty
						+ " Previous inventory: " + prevQty + " New inventory: " + newQty + "<br></h2>");
		}

		if(sufficientStock) {
			con.commit();
			// Attempt to mark order as shipped if status column exists
			try {
				PreparedStatement psStatus = con.prepareStatement("UPDATE ordersummary SET orderStatus = ? WHERE orderId = ?");
				psStatus.setString(1, "Shipped");
				psStatus.setString(2, orderId);
				psStatus.executeUpdate();
				psStatus.close();
				out.println("<h3>Order status updated to: Shipped</h3>");
			} catch (SQLException ignore) {
				// Status column may not exist; proceed without failing
			}
			out.println("<h2>Shipment successfully processed.</h2>");
		} else {
			con.rollback();
			out.println("<h2>Shipment not done. Insufficient inventory for product id: " + productId + "</h2>");
		}


		con.setAutoCommit(true);


	}
	catch(SQLException e)
	{
		out.println(e);
	}

	
%>
			<div class="mt-3">
				<a href="index.jsp" class="btn btn-primary">Back to Main Page</a>
			</div>
		</div>
	</div>
</div>

</body>
</html>
