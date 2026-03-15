<%@ page import="java.sql.*" %>  
<%@ page import="java.text.SimpleDateFormat" %>
<%@ include file="../db/dbconnection.jsp" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<%
String pnr = request.getParameter("pnr");
String flight_no = request.getParameter("flight_no");

Connection con = (Connection)application.getAttribute("con");

/* BOOKING DETAILS */

PreparedStatement ps = con.prepareStatement(
"SELECT booking_id,cust_fname,cust_lname,flight_no,from_city,to_city,depart_date,arrival_date,status,pnr " +
"FROM bookings WHERE pnr=? AND flight_no=?"
);

ps.setString(1,pnr);
ps.setString(2,flight_no);

ResultSet rs = ps.executeQuery();

int booking_id = 0;

SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy hh:mm a");
%>

<!DOCTYPE html>
<html>
<head>
<title>My Ticket</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
}

.ticket{
width:700px;
margin:80px auto;
padding:30px;
background:white;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
text-align:center;
margin-bottom:20px;
}

.info{
margin:8px 0;
font-size:16px;
}

table{
width:100%;
margin-top:20px;
border-collapse:collapse;
}

th,td{
border:1px solid #ccc;
padding:8px;
text-align:center;
}

th{
background:#eee;
}

.boarding{
color:#0b7dda;
font-weight:bold;
}

.btn{
padding:12px 25px;
font-size:16px;
border:none;
background:#007bff;
color:white;
border-radius:6px;
cursor:pointer;
}

.btn:hover{
background:#0056b3;
}

</style>

</head>

<body>

<div class="ticket">

<h2>Flight Ticket </h2>

<%

if(rs.next()){

booking_id = rs.getInt("booking_id");

%>

<div class="info"><b>PNR:</b> <%=rs.getString("pnr")%></div>

<div class="info"><b>Flight:</b> <%=rs.getString("flight_no")%></div>

<div class="info"><b>Route:</b> <%=rs.getString("from_city")%> To <%=rs.getString("to_city")%></div>

<div class="info">
<b>Departure:</b> <%= sdf.format(rs.getTimestamp("depart_date")) %>
</div>

<div class="info">
<b>Arrival:</b> <%= sdf.format(rs.getTimestamp("arrival_date")) %>
</div>

<div class="info"><b>Status:</b> <%=rs.getString("status")%></div>

<h3>Passengers</h3>

<table>

<tr>
<th>No</th>
<th>First Name</th>
<th>Last Name</th>
<th>Passport</th>
<th>Seat Number</th>
<th>Boarding Time</th>
</tr>

<%

PreparedStatement ps2 = con.prepareStatement(
"SELECT f_name,l_name,passport,seat_no,boarding_time FROM passenger WHERE booking_id=?"
);

ps2.setInt(1,booking_id);

ResultSet rs2 = ps2.executeQuery();

int i=1;

while(rs2.next()){
%>

<tr>

<td><%=i++%></td>

<td><%=rs2.getString("f_name")%></td>

<td><%=rs2.getString("l_name")%></td>

<td><%=rs2.getString("passport")%></td>

<td><%=rs2.getString("seat_no")%></td>

<td>
<%
Timestamp bt = rs2.getTimestamp("boarding_time");
if(bt!=null){
out.print(sdf.format(bt));
}
%>
</td>

</tr>

<%
}
%>

</table>

<form action="ticket.jsp" method="get">

<input type="hidden" name="pnr" value="<%=pnr%>">
<input type="hidden" name="flight_no" value="<%=flight_no%>">

<div style="text-align:center;margin-top:30px;">
<button class="btn">Generate Ticket <i class="fa-solid fa-plane"></i></button>
</div>

</form>
<form action="cancel_ticket.jsp" method="post">

<input type="hidden" name="booking_id" value="<%=booking_id%>">

<div style="text-align:center;margin-top:15px;">
<button class="btn" style="background:#dc3545;">
Cancel Ticket <i class="fa-solid fa-ban"></i>
</button>
</div>

</form>
<%
}else{
%>

<h3 style="color:red;text-align:center;">Ticket Not Found</h3>

<%
}
%>

</div>

</body>
</html>