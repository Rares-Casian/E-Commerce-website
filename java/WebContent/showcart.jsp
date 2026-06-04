<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Shopping Cart</title>
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #121a2f; /* Solid 3D-themed background */
            color: #eaf0ff;
            margin: 0;
        }
        /* High-contrast table on dark background */
        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
            background-color: transparent;
        }
        .table { color: #eaf0ff; }
        .table td, .table th { border-color: #3a4966; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: #162034; }
        .table-striped tbody tr:nth-of-type(even) { background-color: #1b243a; }
        .container { max-width: 900px; margin: 24px auto; }
        th, td {
            border: 1px solid #3a4966;
            padding: 8px;
            text-align: center;
        }
        th { background-color: #233048; color: #eaf0ff; }
        td { color: #eaf0ff; }
        h1, h2 { text-align: center; color: #eaf0ff; }
        a { color: #8cbcff; text-decoration: none; }

        header {
            background-color: rgba(15, 23, 42, 0.6);
            padding: 15px;
            text-align: left;
        }

        header a {
            text-decoration: none;
            color: #eaf0ff;
            background-color: #0d6efd;
            padding: 10px 20px;
            margin: 0;
            border-radius: 6px;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        header a:hover {
            background-color: #0b5ed7;
        }



    </style>
</head>
<body>

<%@ include file="header.jsp" %>


<div class="container">
    <header style="margin-bottom:12px;">
        <a href="index.jsp">Shop</a>
    </header>
    








<%
    // Get the product list from session
    @SuppressWarnings("unchecked")
    HashMap<String, ArrayList<Object>> productList = 
        (HashMap<String, ArrayList<Object>>) session.getAttribute("productList");

    if (productList == null) {
        productList = new HashMap<String, ArrayList<Object>>();
        session.setAttribute("productList", productList);
    }


    if (productList.isEmpty()) {
        out.println("<h1>Your shopping cart is empty!</h1>");
    } else {
        NumberFormat currFormat = NumberFormat.getCurrencyInstance();
        out.println("<h1>Your Shopping Cart</h1>");
        out.print("<table class='table table-striped table-bordered'><tr><th>Product Id</th><th>Product Name</th><th>Quantity</th>");
        out.println("<th>Price</th><th>Subtotal</th><th>Action</th></tr>");

        double total = 0.0;

        for (Map.Entry<String, ArrayList<Object>> entry : productList.entrySet()) {
            ArrayList<Object> product = entry.getValue();
            if (product == null || product.size() < 4) continue;

            String productId = product.get(0) != null ? product.get(0).toString() : "";
            String productName = product.get(1) != null ? product.get(1).toString() : "";

            int qty = 0;
            double pr = 0.0;

            try {
                Object qtyObj = product.get(3);
                if (qtyObj != null) {
                    if (qtyObj instanceof Integer) {
                        qty = (Integer) qtyObj;
                    } else {
                        qty = Integer.parseInt(qtyObj.toString());
                    }
                }
            } catch (Exception e) { qty = 0; }

            try {
                Object priceObj = product.get(2);
                if (priceObj != null) {
                    if (priceObj instanceof Double) {
                        pr = (Double) priceObj;
                    } else if (priceObj instanceof Integer) {
                        pr = ((Integer) priceObj).doubleValue();
                    } else {
                        pr = Double.parseDouble(priceObj.toString());
                    }
                }
            } catch (Exception e) { pr = 0.0; }

            double subtotal = qty * pr;

            out.print("<tr>");
            out.print("<td>" + productId + "</td>");
            out.print("<td>" + productName + "</td>");
            out.print("<td align='center'>" + qty + "</td>");
            out.print("<td align='right'>" + currFormat.format(pr) + "</td>");
            out.print("<td align='right'>" + currFormat.format(subtotal) + "</td>");
            out.print("<td><a class='btn btn-sm btn-outline-danger' href='removefromcart.jsp?id=" + productId + "'>Remove</a></td>");
            out.println("</tr>");

            total += subtotal;
        }

        out.println("<tr><td colspan='4' align='right'><b>Order Total</b></td>"
                + "<td align='right'>" + currFormat.format(total) + "</td></tr>");
        out.println("</table>");

        out.println("<div style='text-align:center; margin:16px 0;'>"
            + "<a class='btn btn-primary' href='checkout.jsp' style='margin-right:8px;'>Check Out</a>"
            + "<a class='btn btn-outline-danger' href='clearcart.jsp'>Clear Cart</a>"
            + "</div>");
    }
%>

<h2 style="text-align:center;"><a href="listprod.jsp">Continue Shopping</a></h2>
</div>
</body>
</html>
