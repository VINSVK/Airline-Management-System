<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String id = request.getParameter("id");
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
 "UPDATE bookings SET status='CANCELLED' " +
 "WHERE booking_id=? AND depart_date > CURDATE()"
);

ps.setInt(1,Integer.parseInt(id));
ps.executeUpdate();

response.sendRedirect("my_flights.jsp");
%>
