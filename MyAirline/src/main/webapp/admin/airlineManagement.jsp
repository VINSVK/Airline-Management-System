<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="../db/dbconnection.jsp" %>
<%@ page import="java.sql.*" %>

<%
String search = request.getParameter("search");
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps;

if(search != null && !search.trim().isEmpty()){
    ps = con.prepareStatement(
        "SELECT a.airline_id, a.airline_name, a.added_date, " +
        "(SELECT COUNT(*) FROM flight f WHERE f.airline_id = a.airline_id) AS flight_count " +
        "FROM airline a WHERE a.airline_name LIKE ?"
    );
    ps.setString(1, "%" + search + "%");
} else {
    ps = con.prepareStatement(
        "SELECT a.airline_id, a.airline_name, a.added_date, " +
        "(SELECT COUNT(*) FROM flight f WHERE f.airline_id = a.airline_id) AS flight_count " +
        "FROM airline a"
    );
}

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Airline Management</title>

<!-- CSS -->
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="airlineManagement.css">
<link rel="stylesheet" href="navbar1.css">

<!-- Font Awesome  -->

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
        <li class="active"><a href="airlineManagement.jsp"><i class="fa fa-plane"></i> Airline Management</a></li>
        <li><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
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
        <h2>Airline Details</h2>
        <a href="add_airline.jsp" class="btn-add">
            <i class="fa fa-plane"></i> Add New Airline
        </a>
    </div>

    <!-- Search -->
    <form method="get" class="search-box">
        <input type="text" name="search" placeholder="You can search here">
        <button type="submit"><i class="fa fa-search"></i> Search</button>
    </form>

    <!-- Airline Table -->
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Airline Name</th>
                    <th>No of Flights</th>
                    <th>Make Changes</th>
                    <th>Added Date</th>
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
                    <td><%= rs.getInt("flight_count") %></td>
                    <td>
                        <a href="add_flight.jsp?airlineId=<%= rs.getInt("airline_id") %>"
                           class="btn-dark">Add Flight</a>

                        <a href="delete_airline.jsp?id=<%= rs.getInt("airline_id") %>"
                           class="btn-delete"
                           onclick="return confirm('Delete Airline?')">Delete</a>
                    </td>
                    <td><%= rs.getDate("added_date") %></td>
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
