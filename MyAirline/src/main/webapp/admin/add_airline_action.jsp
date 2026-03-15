<%@ include file="../db/dbconnection.jsp" %>
<%@ page import="java.sql.*" %>

<%
String airlineName = request.getParameter("airline_name");
String airlineCode = request.getParameter("airline_code");

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "INSERT INTO airline (airline_name, airline_code, added_date) VALUES (?, ?, CURDATE())"
);

ps.setString(1, airlineName);
ps.setString(2, airlineCode);

ps.executeUpdate();

response.sendRedirect("airlineManagement.jsp");
%>
