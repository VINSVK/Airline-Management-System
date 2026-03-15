<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String flightIdStr = request.getParameter("flightId");

if (flightIdStr == null || flightIdStr.trim().equals("")) {
    out.println("Flight ID missing");
    return;
}

int flightId = Integer.parseInt(flightIdStr);

String source = request.getParameter("source");
String destination = request.getParameter("destination");
String arrival = request.getParameter("arrival_dt");
String departure = request.getParameter("departure_dt");

int eco = Integer.parseInt(request.getParameter("cost_economy"));
int bus = Integer.parseInt(request.getParameter("cost_business"));
int fir = Integer.parseInt(request.getParameter("cost_first"));

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "INSERT INTO flight_schedule " +
    "(flight_id, source, destination, arrival_datetime, departure_datetime, " +
    "cost_economy, cost_business, cost_first, status) " +
    "VALUES (?,?,?,?,?,?,?,?,?)"
);

ps.setInt(1, flightId);
ps.setString(2, source);
ps.setString(3, destination);
ps.setString(4, arrival);
ps.setString(5, departure);
ps.setInt(6, eco);
ps.setInt(7, bus);
ps.setInt(8, fir);
ps.setString(9, "Scheduled");

ps.executeUpdate();

response.sendRedirect("schedule_flight.jsp");
%>
