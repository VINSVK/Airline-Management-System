<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "SELECT f.flight_id, f.flight_no, f.source, f.destination, " +
    "a.airline_name " +
    "FROM flight f " +
    "JOIN airline a ON f.airline_id = a.airline_id"
);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Flights Management</title>

<link rel="stylesheet" href="flights_management.css">
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="navbar1.css">


<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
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
        <li class="active"><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
        <li><a href="schedule_flight.jsp"><i class="fa fa-calendar"></i> scheduled Flights</a></li>
        <li><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="/MyAirline/login_Register_Page.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="main">

    <div class="page-header">
        <h2>Flight Details</h2>
    </div>

    <!-- Flights Table -->
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Airline Name</th>
                    <th>Flight No</th>
                    <th>Source</th>
                    <th>Destination</th>
                    <th>Make Changes</th>
                </tr>
            </thead>

            <tbody>
<%
int i = 1;
while(rs.next()){
%>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= rs.getString("airline_name") %></td>
                    <td><%= rs.getString("flight_no") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                  <td>
    <a href="edit_flight.jsp?flightId=<%= rs.getInt("flight_id") %>"
       class="btn-edit btnleft">
       Edit
    </a>

    <a href="add_schedule.jsp?flightId=<%= rs.getInt("flight_id") %>"
       class="btn-dark btnleft">
       Schedule
    </a>

    <a href="delete_flight.jsp?id=<%= rs.getInt("flight_id") %>"
       class="btn-delete btnleft"
       onclick="return confirm('Delete Flight?')">
       Remove
    </a>
</td>


                </tr>
<%
}
%>
            </tbody>
        </table>
    </div>

    <div class="footer">
        © 2024 VinsFly Airline | Admin Panel
    </div>

</div>

</body>
</html>
