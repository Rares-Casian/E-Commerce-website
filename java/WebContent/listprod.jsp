<%@ page import="java.sql.*,java.net.URLEncoder" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
    <title>3D Printing Time</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            /* 3D-themed subtle gradient background */
            background: linear-gradient(180deg, #0e013d 0%, #1a1f3b 60%, #f7f8fa 100%);
            margin: 0;
            padding: 0;
            color: #eaf0ff; /* improve contrast on dark sections */
        }

        h1 {
            text-align: center;
            margin-top: 30px;
            color: #eaf0ff; /* readable on dark gradient */
        }

        form {
            text-align: center;
            margin: 20px 0;
        }

        input[type="text"] {
            width: 300px;
            padding: 8px;
            font-size: 16px;
        }

        input[type="submit"], input[type="reset"] {
            padding: 8px 15px;
            font-size: 16px;
            margin-left: 5px;
            cursor: pointer;
        }

        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        th, td {
            border: 1px solid #333;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #e0e0e0;
        }

        .add-cart-btn {
            text-decoration: none;
            background-color: #28a745;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
        }

        .add-cart-btn:hover {
            background-color: #218838;
        }

        h2 {
            text-align: center;
            color: #eaf0ff; /* readable on dark gradient */
            margin-top: 30px;
        }

        header {
            background-color: rgba(0, 0, 0, 0.6);
            padding: 15px;
            text-align: left;
            color: #eaf0ff;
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



    </style>
</head>
<body>

<%@ include file="header.jsp" %>

    <header>
        <a href="index.jsp">Back</a>
    </header>

<h1>Find 3D printers, filaments, resins, and upgrades</h1>

<form method="get" action="listprod.jsp">
    <input type="text" name="productName" size="50">
    <input type="submit" value="Submit">
    <input type="reset" id="resetButton" value="Reset"> (Leave blank for all products)
</form>

<%
String name = request.getParameter("productName");

try {
    Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
} catch (java.lang.ClassNotFoundException e) {
    out.println("ClassNotFoundException: " + e);
}

String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";

try (Connection con = DriverManager.getConnection(url, uid, pw);) {
    NumberFormat currFormat = NumberFormat.getCurrencyInstance();
    boolean hasInput = name != null && !name.equals("");
    String sql1 = "SELECT productName, productPrice, productId FROM product WHERE productName LIKE ?";
    String sql2 = "SELECT productName, productPrice, productId FROM product";
    PreparedStatement pst = null;
    String output = "";

    if (!hasInput) {
        pst = con.prepareStatement(sql2);
        output = "All 3D Printing Products";
    } 
    else {
        pst = con.prepareStatement(sql1);
        pst.setString(1, "%" + name + "%");
        output = "Results for '" + name + "'";
    }


    out.println("<h2>" + output + "</h2>");
    ResultSet rst = pst.executeQuery();

    out.println("<table>");
    out.println("<tr><th></th><th>Product Name</th><th>Price</th></tr>");

    while (rst.next()) {
        int id = rst.getInt("productId");
        String prodName = rst.getString("productName");
        double price = rst.getDouble("productPrice");

        String addToCart = "addcart.jsp?id=" + id
                + "&name=" + URLEncoder.encode(prodName, "UTF-8")
                + "&price=" + price;

        out.println("<tr>");
        out.println("<td><a class='add-cart-btn' href='" + addToCart + "'>Add to Cart</a></td>");
        out.println("<td><a href='product.jsp?id=" + id + "'>" + prodName + "</a></td>");
        out.println("<td>" + currFormat.format(price) + "</td>");
        out.println("</tr>");
    }

    out.println("</table>");

    pst.close();
    rst.close();

} catch (SQLException ex) {
    out.println("<p style='color:red; text-align:center;'>Database Error: " + ex + "</p>");
}
%>



</body>
</html>
