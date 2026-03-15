<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
int flightId = Integer.parseInt(request.getParameter("flightId"));
String flightNo = request.getParameter("flight_no");
String source = request.getParameter("source");
String destination = request.getParameter("destination");

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "UPDATE flight SET flight_no=?, source=?, destination=? WHERE flight_id=?"
);

ps.setString(1, flightNo);
ps.setString(2, source);
ps.setString(3, destination);
ps.setInt(4, flightId);

ps.executeUpdate();

response.sendRedirect("flights_management.jsp");
%>
