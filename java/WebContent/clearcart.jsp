<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF8"%>
<%
    @SuppressWarnings("unchecked")
    HashMap<String, ArrayList<Object>> productList =
        (HashMap<String, ArrayList<Object>>) session.getAttribute("productList");

    // Reset to an empty cart
    productList = new HashMap<String, ArrayList<Object>>();
    session.setAttribute("productList", productList);

    // Optionally, clear any other cart-related session flags here

    // Redirect back to cart page
    response.sendRedirect("showcart.jsp");
%>
