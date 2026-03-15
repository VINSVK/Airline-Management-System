<%@ page import="java.sql.*" %>
<%@ include file="db/dbconnection.jsp" %>

<!DOCTYPE html>
<html>
<head>
<title>Flight Status</title>

<link rel="stylesheet" href="flightStatus.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

</head>

<body>

<header class="fs-navbar">
<div class="fs-logo">
<img src="images/VinsFly.png" class="fs-logo-img">
</div>

<nav class="fs-nav">
<a href="index.jsp">HOME</a>
<a href="flightStatus.jsp">MY FLIGHTS</a>
<a href="about.jsp">ABOUT</a>
<a href="#">FEEDBACK</a>
</nav>
</header>


<section class="fs-main">

<h2 class="fs-title">Flight Status</h2>

<form class="fs-form" action="passenger/view_ticket.jsp" method="post">

    <div class="fs-input-box">
        <label>PNR Number</label>
        <input type="text" name="pnr" placeholder="Enter PNR" required>
    </div>

    <div class="fs-input-box">
        <label>Flight Number</label>
        <input type="text" name="flight_no" placeholder="Enter Flight Number" required>
    </div>

    <button type="submit" class="fs-search-btn">Check Ticket</button>

</form>


<%

String flightNo = request.getParameter("flight_no");
String departDate = request.getParameter("depart_date");

if(flightNo != null && departDate != null){

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(

"SELECT * FROM bookings WHERE flight_no=? AND depart_date=?"

);

ps.setString(1, flightNo);
ps.setDate(2, java.sql.Date.valueOf(departDate));

ResultSet rs = ps.executeQuery();

if(rs.next()){
%>

<div class="fs-result">

<p><strong>Passenger :</strong> <%=rs.getString("cust_fname")%> <%=rs.getString("cust_lname")%></p>

<p><strong>Flight Number :</strong> <%=rs.getString("flight_no")%></p>

<p><strong>From :</strong> <%=rs.getString("from_city")%></p>

<p><strong>To :</strong> <%=rs.getString("to_city")%></p>

<p><strong>Departure :</strong> <%=rs.getDate("depart_date")%></p>

<p><strong>Arrival :</strong> <%=rs.getDate("arrival_date")%></p>

<p><strong>Class :</strong> <%=rs.getString("class_type")%></p>

<p><strong>Status :</strong> <%=rs.getString("status")%></p>

</div>

<%
}else{
%>

<div class="fs-result">
<p><strong>No Flight Found</strong></p>
</div>

<%
}

rs.close();
ps.close();
}
%>

</section>

</body>
</html>