<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
Connection con = (Connection) application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "SELECT s.schedule_id, a.airline_name, f.flight_no, " +
    "s.source, s.destination, s.arrival_datetime, s.departure_datetime, " +
    "s.cost_economy, s.cost_business, s.cost_first, s.status " +
    "FROM flight_schedule s " +
    "JOIN flight f ON s.flight_id = f.flight_id " +
    "JOIN airline a ON f.airline_id = a.airline_id " +
    "ORDER BY s.schedule_id DESC"
);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Schedule Flight</title>

<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="schedule_flight.css">
<link rel="stylesheet" href="navbar1.css">

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body>

<!-- ===== HEADER ===== -->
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

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <h2>VinsFly Admin</h2>
    <ul>
        <li><a href="adminDashboard.jsp"><i class="fa fa-chart-line"></i> Dashboard</a></li>
        <li><a href="airlineManagement.jsp"><i class="fa fa-plane"></i> Airline Management</a></li>
        <li><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
        <li class="active"><a href="schedule_flight.jsp"><i class="fa fa-calendar"></i> scheduled Flights</a></li>
         <li><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="/MyAirline/login_Register_Page.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <div class="page-header">
        <h2>Scheduled Flight Details</h2>
    </div>

    <!-- ===== TABLE ===== -->
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Airline</th>
                    <th>Flight No</th>
                    <th>SRC</th>
                    <th>DEST</th>
                    <th>ADT</th>
                    <th>DDT</th>
                    <th>CEC</th>
                    <th>CBC</th>
                    <th>CFC</th>
                    <th>Status</th>
                    <th>Update</th>
                </tr>
            </thead>

            <tbody>
<%
int i = 1;
while (rs.next()) {
%>
                <tr>
                    <td><%= i++ %></td>
                    <td><%= rs.getString("airline_name") %></td>
                    <td><%= rs.getString("flight_no") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getTimestamp("arrival_datetime") %></td>
                    <td><%= rs.getTimestamp("departure_datetime") %></td>
                    <td><%= rs.getInt("cost_economy") %></td>
                    <td><%= rs.getInt("cost_business") %></td>
                    <td><%= rs.getInt("cost_first") %></td>
                    <td><%= rs.getString("status") %></td>

                    <td>
                        <a href="edit_schedule.jsp?scheduleId=<%= rs.getInt("schedule_id") %>"
                           class="btn-edit">
                            <i class="fa fa-pen"></i> Edit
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
