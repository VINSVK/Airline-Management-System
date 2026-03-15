<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
int airlineId = Integer.parseInt(request.getParameter("airlineId"));
String flightNo = request.getParameter("flight_no");
String source = request.getParameter("source");
String destination = request.getParameter("destination");

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "INSERT INTO flight (airline_id, flight_no, source, destination) VALUES (?, ?, ?, ?)"
);

ps.setInt(1, airlineId);
ps.setString(2, flightNo);
ps.setString(3, source);
ps.setString(4, destination);

ps.executeUpdate();

// redirect after success
response.sendRedirect("flights_management.jsp");
%>
