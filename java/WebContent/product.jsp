<%@ page import="java.util.HashMap" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<%@ include file="jdbc.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>3D Printing Time — Product</title>
<link href="css/bootstrap.min.css" rel="stylesheet">
<style>
    body { background: #121a2f; color: #eaf0ff; font-family: Arial, sans-serif; margin: 0; }
    .container { max-width: 900px; margin: 32px auto; }
    .card { background-color: #1b243a; color: #eaf0ff; border: 1px solid #3a4966; }
    .card-header { background-color: #233048; }
    .price { font-size: 1.25rem; }
    .btn-primary { background-color: #0d6efd; border-color: #0d6efd; }
    .btn-primary:hover { background-color: #0b5ed7; border-color: #0b5ed7; }
    a { color: #8cbcff; }
    img.product-img { max-width: 100%; height: auto; border-radius: 8px; border: 1px solid #3a4966; }
</style>
</head>
<body>

<%@ include file="header.jsp" %>

<%
// Get product name to search for
// TODO: Retrieve and display info for the product

String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";


String productId = request.getParameter("id");

String sql = "SELECT productName, productId, productPrice, productImageURL FROM product WHERE productId = ?";
PreparedStatement pst = null;

String pname = null;
int pid = 0;
String price = null;
String imgURL =null;
NumberFormat currFormat = NumberFormat.getCurrencyInstance();
try(Connection con = DriverManager.getConnection(url,uid,pw);)
{

    pst = con.prepareStatement(sql);
    pst.setString(1,productId);
    ResultSet rst = pst.executeQuery();

    while(rst.next()) //Should only be 1 row
    {
         pname = rst.getString(1);
         pid = rst.getInt(2);
         price = rst.getString(3); 
         imgURL = rst.getString(4);
    }

    out.println("<div class='container'>");
    out.println("  <div class='card'>");
    out.println("    <div class='card-header text-white'>Product Details</div>");
    out.println("    <div class='card-body'>");

    out.println("      <h3 class='mb-3'>" + pname + "</h3>");

    if (imgURL != null) {
        out.println("      <div class='mb-3'>");
        out.println("        <img class='product-img' src='" + imgURL + "' alt='Product image from URL'>");
        out.println("      </div>");

        out.println("      <div class='mb-3'>");
        out.println("        <img class='product-img' src='displayImage.jsp?id=" + pid + "' alt='Product image from database'>");
        out.println("      </div>");
    }

    out.println("      <p><strong>Id:</strong> " + pid + "</p>");
    out.println("      <p class='price'><strong>Price:</strong> " + currFormat.format(Double.parseDouble(price)) + "</p>");

    out.println("      <div class='d-flex gap-2 mt-3'>");
    out.println("        <a class='btn btn-primary' href='addcart.jsp?id=" + pid + "&name=" + java.net.URLEncoder.encode(pname, "UTF-8") + "&price=" + price + "'>Add to Cart</a>");
    out.println("        <a class='btn btn-link' href='listprod.jsp'>Continue Shopping</a>");
    out.println("      </div>");

    out.println("    </div>");
    out.println("  </div>");
    out.println("</div>");



    
    pst.close();
    rst.close();
}
catch(SQLException e)
{
    out.print(e);
}


// TODO: If there is a productImageURL, display using IMG tag
		
// TODO: Retrieve any image stored directly in database. Note: Call displayImage.jsp with product id as parameter.
		
// TODO: Add links to Add to Cart and Continue Shopping
%>

</body>
</html>

