<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Chanyee's Grocery Order List</title>
    <style>
        
        
        header {
            background-color: rgba(0, 0, 0, 0.6);
            padding: 15px;
            text-align: left;
        }

        header a {
            text-decoration: none;
            color: white;
            background-color: #007BFF;
            padding: 10px 20px;
            margin: 0 10px;
            border-radius: 5px;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        header a:hover {
            background-color: #0056b3;
        }
        
        
        body {
            font-family: Arial, sans-serif;
            background: #121a2f; /* Solid 3D-themed background */
            color: #eaf0ff;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #eaf0ff;
            margin-top: 30px;
        }

        table {
            border-collapse: collapse;
            width: 90%;
            margin: 20px auto;
            background-color: transparent;
        }

        th, td {
            border: 1px solid #3a4966;
            padding: 8px;
            text-align: center;
        }

        th {
            background-color: #233048;
            color: #eaf0ff;
        }

        tr:nth-child(even) { background-color: #1b243a; }
        tr:nth-child(odd) { background-color: #162034; }

        .product-table {
            margin-left: 50px;
            width: 80%;
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

 <!-- Header with navigation buttons -->
    <header>
        <a href="index.jsp">Back</a>
    </header>




<h1>Chanyee's Grocery Order List</h1>

<%
try {
    Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
} catch (java.lang.ClassNotFoundException e) {
    out.println("ClassNotFoundException: " + e);
}

String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";

try (Connection con = DriverManager.getConnection(url, uid, pw);
     Statement stmt = con.createStatement();) {

    NumberFormat currFormat = NumberFormat.getCurrencyInstance();

    // Optional filter: when mine=1 and a user is authenticated, show only their orders.
    String mine = request.getParameter("mine");
    String authenticatedUser = (String) session.getAttribute("authenticatedUser");

    String sql1;
    PreparedStatement userOrdersStmt = null;
    ResultSet rst;

    if ("1".equals(mine) && authenticatedUser != null && authenticatedUser.length() > 0) {
        sql1 = "SELECT os.orderId, os.orderDate, c.customerId, c.firstName, c.lastName, os.totalAmount " +
               "FROM ordersummary os " +
               "JOIN customer c ON c.customerId = os.customerId " +
               "WHERE c.userid = ?";
        userOrdersStmt = con.prepareStatement(sql1);
        userOrdersStmt.setString(1, authenticatedUser);
        rst = userOrdersStmt.executeQuery();
        out.println("<h3 style='text-align:center;'>Your Orders</h3>");
    } else {
        sql1 = "SELECT ordersummary.orderId, orderDate, customer.customerId, firstName, lastName, totalAmount " +
               "FROM ordersummary " +
               "JOIN customer ON customer.customerId = ordersummary.customerId";
        rst = stmt.executeQuery(sql1);
    }

    String sql2 = "SELECT productId, quantity, price FROM orderproduct WHERE orderId = ?";
    PreparedStatement pst = con.prepareStatement(sql2);

    out.println("<table>");
    out.println("<tr><th>Order Id</th><th>Order Date</th><th>Customer Id</th><th>Customer Name</th><th>Total Amount</th></tr>");

    while (rst.next()) {
        int orderId = rst.getInt("orderId");

        out.println("<tr>");
        out.println("<td>" + orderId + "</td>");
        out.println("<td>" + rst.getDate("orderDate") + " " + rst.getTime("orderDate") + "</td>");
        out.println("<td>" + rst.getInt("customerId") + "</td>");
        out.println("<td>" + rst.getString("firstName") + " " + rst.getString("lastName") + "</td>");
        out.println("<td>" + currFormat.format(rst.getDouble("totalAmount")) + "</td>");
        out.println("</tr>");

        pst.setInt(1, orderId);
        ResultSet rst2 = pst.executeQuery();

        out.println("<tr><td colspan='5'>");
        out.println("<table class='product-table'>");
        out.println("<tr><th>Product Id</th><th>Quantity</th><th>Price</th></tr>");

        while (rst2.next()) {
            out.println("<tr>");
            out.println("<td>" + rst2.getInt("productId") + "</td>");
            out.println("<td>" + rst2.getInt("quantity") + "</td>");
            out.println("<td>" + currFormat.format(rst2.getDouble("price")) + "</td>");
            out.println("</tr>");
        }

        out.println("</table>");
        out.println("</td></tr>");
        rst2.close();
    }

    out.println("</table>");
    rst.close();
    if (userOrdersStmt != null) userOrdersStmt.close();
    pst.close();
} catch (SQLException ex) {
    out.println("<p style='color:red; text-align:center;'>Database Error: " + ex + "</p>");
}
%>

</body>
</html>
