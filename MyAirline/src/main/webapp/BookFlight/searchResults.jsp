<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*"%>
<%@ include file="../db/dbconnection.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Flight Search Results</title>

    <link rel="stylesheet" href="searchResults.css">
    <link rel="stylesheet" href="/MyAirline/index.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body style="
background: url('/MyAirline/images/Bimg.jpg') no-repeat center center fixed;
background-size: cover;">

<!-- ===== NAVBAR ===== -->
<header class="navbar">
    <div class="logo">
        <img src="/MyAirline/images/VinsFly.png">
    </div>

    <nav>
        <a href="/MyAirline/index.jsp">HOME</a>
        <a href="#">MY FLIGHTS</a>
        <a href="#">ABOUT</a>
        <a href="#">FEEDBACK</a>
    </nav>
</header>

<!-- ===== HERO ===== -->
<section class="hero">
    <div class="hero-text">
        <h1>Find Your Perfect Flight</h1>
        <p>Fast • Safe • Comfortable</p>
    </div>
</section>

<!-- ===== RESULTS ===== -->
<section class="results-container">

<h2 class="title">Available Flights</h2>

<%
Connection con = (Connection)application.getAttribute("con");
String from = request.getParameter("from");
String to = request.getParameter("to");

// ✅ Session check
Integer passengerId = (Integer)session.getAttribute("passengerId");
boolean loggedIn = passengerId != null;

if(con == null){
%>
<p class="error">Database connection not available</p>

<%
} else if(from != null && to != null){

    String sql =
        "SELECT fs.schedule_id, a.airline_name, f.flight_no, " +
        "fs.departure_datetime, fs.arrival_datetime, " +
        "fs.cost_economy, fs.cost_business, fs.cost_first " +
        "FROM flight_schedule fs " +
        "JOIN flight f ON fs.flight_id = f.flight_id " +
        "JOIN airline a ON f.airline_id = a.airline_id " +
        "WHERE LOWER(TRIM(fs.source)) = LOWER(?) " +
        "AND LOWER(TRIM(fs.destination)) = LOWER(?) " +
        "AND fs.status='Scheduled'";

    PreparedStatement ps = con.prepareStatement(sql);
    ps.setString(1, from.trim());
    ps.setString(2, to.trim());
    ResultSet rs = ps.executeQuery();

    boolean found = false;

    while(rs.next()){
        found = true;
%>

<div class="flight-card">

    <div class="flight-img">
        <img src="/MyAirline/images/plane.jpg">
    </div>

    <div class="flight-info">
        <h3><%= rs.getString("airline_name") %> - <%= rs.getString("flight_no") %></h3>
        <p class="route"><%= from %> ✈ <%= to %></p>
        <p>Departure: <%= rs.getTimestamp("departure_datetime") %></p>
        <p>Arrival: <%= rs.getTimestamp("arrival_datetime") %></p>
        <p class="price economy">Economy : ₹ <%= rs.getInt("cost_economy") %></p>
        <p class="price business">Business : ₹ <%= rs.getInt("cost_business") %></p>
        <p class="price first">First Class : ₹ <%= rs.getInt("cost_first") %></p>

<% if(loggedIn){ %>
    <!-- User logged in → show Book Now -->
    <form method="post" action="bookFlight.jsp">
        <input type="hidden" name="schedule_id" value="<%= rs.getInt("schedule_id") %>">
        <input type="hidden" name="flight_no" value="<%= rs.getString("flight_no") %>">
        <input type="hidden" name="from_city" value="<%= from %>">
        <input type="hidden" name="to_city" value="<%= to %>">
        <input type="hidden" name="departure" value="<%= rs.getTimestamp("departure_datetime") %>">
        <input type="hidden" name="arrival" value="<%= rs.getTimestamp("arrival_datetime") %>">
        <input type="hidden" name="eco_price" value="<%= rs.getInt("cost_economy") %>">
        <input type="hidden" name="bus_price" value="<%= rs.getInt("cost_business") %>">
        <input type="hidden" name="first_price" value="<%= rs.getInt("cost_first") %>">
        <button class="btn-book">Book Now</button>
    </form>
<% } else { %>
    <!-- Not logged in → show message -->
    <p class="login-msg">You must <a href="../login_Register_Page.jsp">login</a> to book this flight.</p>
<% } %>

    </div>
</div>

<%
    }

    if(!found){
%>
<p class="no-flight">No flights available for this route</p>
<%
    }

    rs.close();
    ps.close();
}
%>

</section>

</body>
</html>