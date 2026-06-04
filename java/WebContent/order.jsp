<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Iterator" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Chanyee's Grocery Order Processing</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #121a2f; /* Solid 3D-themed background */
            color: #eaf0ff;
            margin: 0px;
        }
        h1 { color: #eaf0ff; }
        table {
            border-collapse: collapse;
            width: 80%;
            margin-bottom: 30px;
            background-color: transparent;
        }
        th, td {
            border: 1px solid #3a4966;
            padding: 10px;
            text-align: center;
        }
        th { background-color: #233048; color: #eaf0ff; }
        tr:nth-child(even) { background-color: #1b243a; color: #eaf0ff; }
        tr:nth-child(odd) { background-color: #162034; color: #eaf0ff; }
        .shop-btn {
            display: inline-block;
            text-decoration: none;
            background-color: #0d6efd;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 18px;
            margin-top: 20px;
        }
        .shop-btn:hover {
            background-color: #0b5ed7;
        }

        header {
            background-color: rgba(15, 23, 42, 0.6);
            padding: 15px;
            text-align: left;
        }

        header a {
            text-decoration: none;
            color: #eaf0ff;
            background-color: #007BFF;
            padding: 10px 20px;
            margin: 0 0px;
            border-radius: 0px;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        header a:hover {
            background-color: #0b5ed7;
        }

        .container {
        position: absolute; /* Allows positioning relative to the viewport */
        top: 50%;          /* Moves the top edge down 50% */
        left: 50%;         /* Moves the left edge right 50% */
        transform: translate(-50%, -50%); /* Moves the element back by half its own width/height */
  
        max-width: 1200px; /* Sets the maximum width the container can grow to */
        width: 95%;
        }

        #centeredHeading {
        /* Optional: Sets text within the h1 to center */
        text-align: center; 
        /* Optional: Gives it a width so the horizontal centering is clearer */
        width: 100%; 
        }


    </style>
</head>
<body>



<% 
// Get customer id and password from checkout form
String custId = request.getParameter("customerId");
String password = request.getParameter("password");

// Validate that customerId is a numeric integer
if (custId == null || custId.trim().isEmpty()) {
    out.println("<header>");
    out.println("<a href=checkout.jsp>Back</a>");
    out.println("</header>");
    out.println("<h1 id=centeredHeading>Customer ID is required.</h1>");
    return;
}
try {
    Integer.parseInt(custId.trim());
} catch (NumberFormatException nfe) {
    out.println("<header>");
    out.println("<a href=checkout.jsp>Back</a>");
    out.println("</header>");
    out.println("<h1 id=centeredHeading>Customer ID must be a numeric integer.</h1>");
    return;
}
@SuppressWarnings({"unchecked"})
HashMap<String, ArrayList<Object>> productList = (HashMap<String, ArrayList<Object>>) session.getAttribute("productList");

// Make connection
String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";

try(Connection con  = DriverManager.getConnection(url, uid, pw);) {

    String sql1 = "SELECT customerId, firstName, lastName FROM customer WHERE customerId = ? AND password = ?";
    PreparedStatement pst1 = con.prepareStatement(sql1);
    pst1.setInt(1, Integer.parseInt(custId));
    pst1.setString(2, password);
    ResultSet rst1 = pst1.executeQuery();

    String firstName = "";
    String lastName = "";
    String fullName = "";

    
    if (productList == null || productList.isEmpty()) 
    {
        out.println("<header>");
        out.println("<a href=index.jsp>Shop</a>");
        out.println("</header>");        
        out.println("<h1 id=centeredHeading>Your shopping cart is empty!</h1>");
        return;
    } else if(rst1.next()) {
        firstName = rst1.getString(2);
        lastName = rst1.getString(3);
        fullName = firstName + " " + lastName;
    } else {
        out.println("<header>");
        out.println("<a href=checkout.jsp>Back</a>");
        out.println("</header>");        
        out.println("<h1 id=centeredHeading>Invalid customer id or password. Go back and try again.</h1>");
        return;
    }

    String sql2 = "INSERT INTO ordersummary(customerId, totalAmount, orderDate) VALUES(?, ?, GETDATE())";
    PreparedStatement pst2 = con.prepareStatement(sql2, Statement.RETURN_GENERATED_KEYS);    
    pst2.setInt(1, Integer.parseInt(custId)); 
    pst2.setDouble(2, 0.0);
    pst2.executeUpdate();
        
    ResultSet keys = pst2.getGeneratedKeys();
    keys.next();
    int orderId = keys.getInt(1);

    String sql3 = "INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (?, ?, ?, ?)";
    PreparedStatement pst3 = con.prepareStatement(sql3);

    Iterator<Map.Entry<String, ArrayList<Object>>> iterator = productList.entrySet().iterator();
    double totalAmount = 0.0;
    while (iterator.hasNext()) { 
        Map.Entry<String, ArrayList<Object>> entry = iterator.next();
        ArrayList<Object> product = entry.getValue();
        String productId = (String) product.get(0);
        String price = (String) product.get(2);
        double pr = Double.parseDouble(price);
        int qty = (Integer)product.get(3);

        pst3.setInt(1, orderId);      
        try {
            pst3.setInt(2, Integer.parseInt(productId));
        } catch (NumberFormatException nfe) {
            throw new SQLException("Invalid productId in cart: " + productId);
        }
        pst3.setInt(3, qty);
        pst3.setDouble(4, pr);

        pst3.executeUpdate();
        totalAmount += pr * qty;
    }

    // Update total amount
    String sql4 = "UPDATE ordersummary SET totalAmount =? WHERE orderId = ?";
    PreparedStatement pst4 = con.prepareStatement(sql4);
    pst4.setDouble(1, totalAmount);
    pst4.setInt(2, orderId);
    pst4.executeUpdate();

    NumberFormat currFormat = NumberFormat.getCurrencyInstance();
    out.println("<div class=container>");
    out.println("<h1>Your Order Summary</h1>");
    out.println("<table><tr><th>Product Id</th><th>Product Name</th><th>Quantity</th><th>Price</th><th>Subtotal</th></tr>");

    Iterator<Map.Entry<String, ArrayList<Object>>> iterator2 = productList.entrySet().iterator();
    while (iterator2.hasNext()) {
        ArrayList<Object> prod = iterator2.next().getValue();
        String pid = (String) prod.get(0);
        String name = (String) prod.get(1);
        int qty = (Integer) prod.get(3);
        double price = Double.parseDouble((String) prod.get(2));

        out.println("<tr><td>"+pid+"</td><td>"+name+"</td><td>"+qty+"</td><td>"+currFormat.format(price)+"</td><td>"+currFormat.format(qty*price)+"</td></tr>");
    }

    out.println("<tr><td colspan='4' align='right'><b>Order Total</b></td><td align='right'>"+currFormat.format(totalAmount)+"</td></tr>");        
    out.println("</table>");

    out.println("<h1>Order completed. Will be shipped soon...</h1>");
    out.println("<h1>Your order reference number is: " + orderId + "</h1>");
    out.println("<h1>Shipping to customer: " + custId + " Name: " + fullName + "</h1>");

    session.removeAttribute("productList");

    // Close statements and result set
    pst1.close();
    pst2.close();
    pst3.close();
    pst4.close();
    rst1.close();

    // Add "Back to Shop" button
    out.println("<a class='shop-btn' href='index.jsp'>Back to Shop</a>");

} catch(SQLException ex) {
    out.println("<p style='color:red;'>Database Error: " + ex + "</p>");
}
%>
</div>
</body>
</html>
