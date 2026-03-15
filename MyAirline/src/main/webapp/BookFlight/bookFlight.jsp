<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ include file="../db/dbconnection.jsp" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Air Ticket Booking Request</title>

<link rel="stylesheet" href="/MyAirline/index.css">
<link rel="stylesheet" href="bookingForm.css">

<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

</head>
<body>

<header class="navbar">

<div class="logo">
<img src="/MyAirline/images/VinsFly.png" class="vinsfly-logo">
</div>

<nav>
<a href="../index.jsp">HOME</a>
<a href="#">MY FLIGHTS</a>
<a href="#">ABOUT</a>
<a href="#">FEEDBACK</a>
</nav>

</header>

<div class="container">

<h2>AIR TICKET BOOKING REQUEST FORM</h2>

<%
String flightNo = request.getParameter("flight_no");
String fromCity = request.getParameter("from_city");
String toCity = request.getParameter("to_city");
String departure = request.getParameter("departure");
String arrival = request.getParameter("arrival");
%>

<%
String error = request.getParameter("error");

if("passenger".equals(error)){
%>

<p style="color:red; text-align:center; font-weight:bold;">
Please add at least one passenger
</p>

<%
}
%>

<form action="../Payment/payment.jsp" method="post">

<!-- PRICE HIDDEN -->

<input type="hidden" name="eco_price"
value="<%= request.getParameter("eco_price") %>">

<input type="hidden" name="bus_price"
value="<%= request.getParameter("bus_price") %>">

<input type="hidden" name="first_price"
value="<%= request.getParameter("first_price") %>">


<!-- CUSTOMER DATA -->

<h3>CUSTOMER DATA</h3>

<div class="section-img left">
<img src="/MyAirline/images/customer.png">
</div>

<div class="row">

<div class="input-group">
<label>First Name*</label>
<input type="text" name="cust_fname" required>
</div>

<div class="input-group">
<label>Last Name*</label>
<input type="text" name="cust_lname" required>
</div>

<div class="input-group">
<label>Telephone*</label>
<input type="text" name="telephone" 
pattern="[0-9]{10}" 
maxlength="10"
placeholder="Enter 10 digit number"
required>
</div>

<div class="input-group">
<label>Address*</label>
<input type="text" name="address" required>
</div>

<div class="input-group">
<label>City*</label>
<input type="text" name="city" required>
</div>

<div class="input-group">
<label>Postal Code*</label>
<input type="text" name="postal" required>
</div>

<div class="input-group">
<label>Country*</label>
<input type="text" name="country" required>
</div>

<div class="input-group">
<label>Email*</label>
<input type="email" name="email" required>
</div>

</div>


<!-- ITINERARY -->

<h3>ITINERARY</h3>

<div class="section-img center">
<img src="/MyAirline/images/itinerary.png">
</div>

<div class="row">

<div class="input-group">
<label>Trip Type</label>
<select name="trip_type">
<option>One Way</option>
<option>Round Trip</option>
</select>
</div>

<div class="input-group">
<label>Flight Number</label>
<input type="text" name="flight_no" value="<%= flightNo %>" readonly>
</div>

<div class="input-group">
<label>Class</label>
<select name="class_type">
<option>Economy</option>
<option>Business</option>
<option>First</option>
</select>
</div>

<div class="input-group">
<label>From*</label>
<input type="text" name="from_city" value="<%= fromCity %>" readonly>
</div>

<div class="input-group">
<label>To*</label>
<input type="text" name="to_city" value="<%= toCity %>" readonly>
</div>

<!-- ✅ FIXED -->

<div class="input-group">
<label>Departure Date*</label>
<input type="text" name="depart_date" value="<%= departure %>" readonly>
</div>

<div class="input-group">
<label>Arrival Date</label>
<input type="text" name="arrival_date" value="<%= arrival %>" readonly>
</div>

</div>




<!-- PASSENGERS -->

<h3>PASSENGERS</h3>

<div class="section-img right">
<img src="/MyAirline/images/passengers.png">
</div>

<table>

<tr>
<th>No</th>
<th>First Name</th>
<th>Last Name</th>
<th>Passport</th>
<th>Visa Expiry</th>
<th>Date of Birth</th>
</tr>

<% for(int i=1;i<=5;i++){ %>

<tr>

<td><%=i%></td>

<td>
<input type="text" name="pfname<%=i%>">
</td>

<td>
<input type="text" name="plname<%=i%>">
</td>

<td>
<input type="text" name="passport<%=i%>">
</td>

<td>
<input type="date" name="visa_exp<%=i%>">
</td>

<td>
<input type="date" name="dob<%=i%>">
</td>

</tr>

<% } %>

</table>

<button type="submit" class="btn">
SEND BOOKING REQUEST
</button>

</form>

</div>

</body>
</html>