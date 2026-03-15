<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));

String source = request.getParameter("source");
String destination = request.getParameter("destination");
String arrival = request.getParameter("arrival_dt");
String departure = request.getParameter("departure_dt");

int eco = Integer.parseInt(request.getParameter("cost_economy"));
int bus = Integer.parseInt(request.getParameter("cost_business"));
int fir = Integer.parseInt(request.getParameter("cost_first"));

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "UPDATE flight_schedule SET " +
    "source=?, destination=?, arrival_datetime=?, departure_datetime=?, " +
    "cost_economy=?, cost_business=?, cost_first=? " +
    "WHERE schedule_id=?"
);

ps.setString(1, source);
ps.setString(2, destination);
ps.setString(3, arrival);
ps.setString(4, departure);
ps.setInt(5, eco);
ps.setInt(6, bus);
ps.setInt(7, fir);
ps.setInt(8, scheduleId);

ps.executeUpdate();

response.sendRedirect("schedule_flight.jsp");
%>
