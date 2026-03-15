<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String flightIdStr = request.getParameter("flightId");
if (flightIdStr == null) {
    out.println("Flight ID missing");
    return;
}

int flightId = Integer.parseInt(flightIdStr);

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "SELECT flight_no, source, destination FROM flight WHERE flight_id=?"
);
ps.setInt(1, flightId);

ResultSet rs = ps.executeQuery();

if (!rs.next()) {
    out.println("Flight not found");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Flight</title>
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="add_flight.css">
</head>

<body>
<div class="main">

<h2>Edit Flight</h2>

<form action="edit_flight_process.jsp" method="post">

    <input type="hidden" name="flightId" value="<%= flightId %>">

    <label>Flight No</label>
    <input type="text" name="flight_no"
           value="<%= rs.getString("flight_no") %>" required>

    <label>Source</label>
    <input type="text" name="source"
           value="<%= rs.getString("source") %>" required>

    <label>Destination</label>
    <input type="text" name="destination"
           value="<%= rs.getString("destination") %>" required>

    <button type="submit">Update Flight</button>
    <a href="flights_management.jsp" class="btn-dark">Back</a>

</form>

</div>
</body>
</html>
