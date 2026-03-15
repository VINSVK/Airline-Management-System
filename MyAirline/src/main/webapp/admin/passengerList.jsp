<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
"SELECT p.passenger_id, p.f_name, p.l_name, p.dob, p.passport, p.visa_exp, b.flight_no, b.pnr, b.status " +
"FROM passenger p LEFT JOIN bookings b ON p.booking_id = b.booking_id"
);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<title>Passenger List</title>

<link rel="stylesheet" href="passengerList.css">

<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="navbar1.css">
</head>

<body>
<!-- ===== HEADER START ===== -->
<header class="navbar1">
    <div class="logo1">
        <img src="/MyAirline/images/VinsFly.png" alt="vinsFly" class="vinsfly-logo1">
    </div>

    <nav>
        <a href="/MyAirline/index.jsp">HOME</a>
        <a href="#">MY FLIGHTS</a>
        <a href="#">ABOUT</a>
        <a href="#">FEEDBACK</a>
    </nav>

</header>
<!-- ===== HEADER END ===== -->

<!-- Sidebar -->
<div class="sidebar">
    <h2>VinsFly Admin</h2>
    <ul>
        <li><a href="adminDashboard.jsp"><i class="fa fa-chart-line"></i> Dashboard</a></li>
        <li><a href="airlineManagement.jsp"><i class="fa fa-plane"></i> Airline Management</a></li>
        <li><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
        <li><a href="schedule_flight.jsp"><i class="fa fa-calendar"></i> scheduled Flights</a></li>
        <li class="active"><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="/MyAirline/login_Register_Page.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<h2>Passenger List</h2>

<div class="table-container">

<table>

<tr>
<th>ID</th>
<th>First Name</th>
<th>Last Name</th>
<th>DOB</th>
<th>Passport</th>
<th>Visa Expiry</th>
<th>Flight No</th>
<th>PNR</th>
<th>Status</th>
</tr>

<%
while(rs.next()){

String status = rs.getString("status");

if(status == null){
status = "PENDING";
}
%>

<tr>

<td><%= rs.getInt("passenger_id") %></td>
<td><%= rs.getString("f_name") %></td>
<td><%= rs.getString("l_name") %></td>
<td><%= rs.getDate("dob") %></td>
<td><%= rs.getString("passport") %></td>
<td><%= rs.getDate("visa_exp") %></td>
<td><%= rs.getString("flight_no") %></td>
<td><%= rs.getString("pnr") %></td>

<td>
<span class="badge <%= "CONFIRMED".equals(status) ? "confirmed" : "pending" %>">
<%= status %>
</span>
</td>

</tr>

<%
}
%>

</table>

</div>

</body>
</html>
