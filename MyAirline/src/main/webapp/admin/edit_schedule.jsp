<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String idStr = request.getParameter("scheduleId");
if (idStr == null) {
    out.println("Schedule ID missing");
    return;
}

int scheduleId = Integer.parseInt(idStr);

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "SELECT s.source, s.destination, s.arrival_datetime, s.departure_datetime, " +
    "s.cost_economy, s.cost_business, s.cost_first, " +
    "a.airline_name, f.flight_no " +
    "FROM flight_schedule s " +
    "JOIN flight f ON s.flight_id = f.flight_id " +
    "JOIN airline a ON f.airline_id = a.airline_id " +
    "WHERE s.schedule_id=?"
);

ps.setInt(1, scheduleId);
ResultSet rs = ps.executeQuery();

if (!rs.next()) {
    out.println("Schedule not found");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Schedule</title>
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="add_schedule.css">
<link rel="stylesheet" href="edit_schedule.css">
</head>

<body>
<div class="main">

<h2>Edit Schedule</h2>

<p style="color:green;"><b>Airline:</b> <%= rs.getString("airline_name") %></p>

<p style="color:green;"><b>Flight No:</b> <%= rs.getString("flight_no") %></p>

<form action="edit_schedule_process.jsp" method="post">

    <input type="hidden" name="scheduleId" value="<%= scheduleId %>">

    <label>Source</label>
    <input type="text" name="source"
           value="<%= rs.getString("source") %>" required>

    <label>Destination</label>
    <input type="text" name="destination"
           value="<%= rs.getString("destination") %>" required>

    <label>Arrival Date Time</label>
    <input type="datetime-local" name="arrival_dt"
           value="<%= rs.getTimestamp("arrival_datetime")
                    .toString().replace(" ", "T") %>" required>

    <label>Departure Date Time</label>
    <input type="datetime-local" name="departure_dt"
           value="<%= rs.getTimestamp("departure_datetime")
                    .toString().replace(" ", "T") %>" required>

    <label>Economy Cost</label>
    <input type="number" name="cost_economy"
           value="<%= rs.getInt("cost_economy") %>" required>

    <label>Business Cost</label>
    <input type="number" name="cost_business"
           value="<%= rs.getInt("cost_business") %>" required>

    <label>First Class Cost</label>
    <input type="number" name="cost_first"
           value="<%= rs.getInt("cost_first") %>" required>

    <div class="button-group">
    <button type="submit">Update Schedule</button>
    <a href="schedule_flight.jsp" class="btn-dark">Back</a>
</div>


</form>

</div>
</body>
</html>
