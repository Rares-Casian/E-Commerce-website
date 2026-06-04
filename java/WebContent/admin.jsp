<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Administrator Page</title>
    <link rel="stylesheet" href="css/bootstrap.min.css" />
    <style>
        .page-content { max-width: 1100px; margin: 28px auto; }
    </style>
</head>
<body>
<%@ include file="header.jsp" %>
<%@ page import="java.text.NumberFormat" %>
<%@ include file="auth.jsp" %>
<%@ include file="jdbc.jsp" %>

<%
// TODO: Write SQL query that prints out total order amount by day

String url = "jdbc:sqlserver://cosc304_sqlserver:1433;DatabaseName=orders;TrustServerCertificate=True";
String uid = "sa";
String pw = "304#sa#pw";

String sql ="SELECT YEAR(orderDate) AS orderYear, " +
            "MONTH(orderDate) AS orderMonth, " +
            "DAY(orderDate) AS orderDay, " +
            "SUM(totalAmount) AS dailyTotal " +
            "FROM ordersummary " +
            "GROUP BY YEAR(orderDate), MONTH(orderDate), DAY(orderDate) " +
            "ORDER BY orderYear, orderMonth, orderDay";

            
NumberFormat currFormat = NumberFormat.getCurrencyInstance();
try(Connection con = DriverManager.getConnection(url,uid,pw);)
{
    PreparedStatement pst = con.prepareStatement(sql);
    ResultSet rst = pst.executeQuery();

    out.println("<div class='page-content container'>");
    out.println("<div class='card shadow-sm'><div class='card-body'>");
    out.println("<h2 class='mb-3'>Administrator Sales Report by Day</h2>");
    out.println("<div class='mb-3'><canvas id='salesChart' height='120'></canvas></div>");

    out.println("<table class='table table-striped table-bordered' cellpadding='10'>");
    out.println("<thead><tr><th>Date</th><th>Total Sales</th></tr></thead>");
    out.println("<tbody>");

    while(rst.next())
    {
        int year = rst.getInt("orderYear");
        int month = rst.getInt("orderMonth");
        int day = rst.getInt("orderDay");
        double total = rst.getDouble("dailyTotal");

        String fullDate = year + "-" + month + "-" + day;

        String totalAmt = currFormat.format(total);

        out.println("<tr>");
        out.println("<td>" + fullDate + "</td>");
        out.println("<td>" + totalAmt + "</td>");
        out.println("</tr>");

        // Build JS arrays for chart
        out.println("<script>window._salesDates = (window._salesDates||[]); window._salesTotals = (window._salesTotals||[]);\n"+
                    "window._salesDates.push('"+fullDate+"');\n"+
                    "window._salesTotals.push("+total+");</script>");
    }

    out.println("</tbody></table>");
    out.println("<div class='mt-3'><a href='admin_customers.jsp'>View All Customers</a></div>");
    out.println("<div class='mt-2'><a href='admin_products.jsp'>Manage Products (Add/Edit/Delete)</a></div>");
    out.println("<div class='mt-2'><a href='admin_manage_orders.jsp'>Manage Orders (Ship)</a></div>");
    out.println("<div class='mt-2'><a href='admin_inventory.jsp'>Manage Inventory</a></div>");
    
    
        


}
catch(SQLException e)
{
    out.println("<div class='text-danger'>"+e+"</div>");
}

out.println("</div></div></div>");

// Chart.js CDN and init script
out.println("<script src='https://cdn.jsdelivr.net/npm/chart.js'></script>");
out.println("<script>\n"+
    "(function(){\n"+
    "  const ctx = document.getElementById('salesChart');\n"+
    "  if(!ctx || !window._salesDates) return;\n"+
    "  new Chart(ctx, {\n"+
    "    type: 'line',\n"+
    "    data: { labels: window._salesDates, datasets: [{ label: 'Daily Sales', data: window._salesTotals, borderColor: '#0d6efd', tension: 0.2 }] },\n"+
    "    options: { scales: { y: { ticks: { callback: (v)=>'$'+v.toFixed(2) } } }, plugins: { legend: { display: true } } }\n"+
    "  });\n"+
    "})();\n"+
"</script>");

%>

</body>
</html>

