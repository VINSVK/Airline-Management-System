<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ include file="../db/dbconnection.jsp" %>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<%
String pnr = request.getParameter("pnr");
String flight_no = request.getParameter("flight_no");

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
"SELECT booking_id, flight_no, from_city, to_city, depart_date, arrival_date, pnr, status FROM bookings WHERE pnr=? AND flight_no=?"
);

ps.setString(1,pnr);
ps.setString(2,flight_no);

ResultSet rs = ps.executeQuery();

SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy hh:mm a");

int booking_id = 0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Boarding Pass</title>

<style>

body{
font-family:'Segoe UI',sans-serif;
background:linear-gradient(135deg,#1c2b4a,#0d1b2a);
padding:40px;
}

.ticket{
width:850px;
margin:auto;
background:white;
border-radius:15px;
overflow:hidden;
box-shadow:0 10px 30px rgba(0,0,0,0.4);
}

.ticket-header{
background:#003566;
color:white;
padding:20px;
display:flex;
justify-content:space-between;
align-items:center;
}

.airline{
font-size:22px;
font-weight:bold;
letter-spacing:2px;
}

.pnr{
font-size:18px;
}

.route{
display:flex;
justify-content:space-between;
padding:30px;
border-bottom:2px dashed #ccc;
}

.city{
font-size:28px;
font-weight:bold;
}

.flight{
text-align:center;
font-size:14px;
color:#666;
}

.info{
display:grid;
grid-template-columns:repeat(4,1fr);
padding:25px;
gap:20px;
}

.label{
font-size:12px;
color:#777;
}

.value{
font-size:18px;
font-weight:bold;
}

.passengers{
padding:20px 30px;
}

table{
width:100%;
border-collapse:collapse;
}

th,td{
padding:10px;
border-bottom:1px solid #eee;
text-align:center;
}

th{
background:#f4f4f4;
}

.footer{
display:flex;
justify-content:space-between;
align-items:center;
padding:20px 30px;
background:#f8f9fa;
}

.barcode{
font-family:monospace;
font-size:18px;
letter-spacing:3px;
}

.btn{
padding:12px 22px;
background:#0077b6;
color:white;
border:none;
border-radius:6px;
cursor:pointer;
font-size:15px;
}

.btn:hover{
background:#023e8a;
}

.cancelled{
text-align:center;
color:red;
font-size:30px;
font-weight:bold;
margin-top:120px;
}

</style>

<script>
function downloadTicket(){
window.print();
}
</script>

</head>

<body>

<%

if(rs.next()){

booking_id = rs.getInt("booking_id");

String status = rs.getString("status");

/* ❌ If ticket cancelled */
if("CANCELLED".equalsIgnoreCase(status)){
%>

<div class="cancelled">
 THIS TICKET HAS BEEN CANCELLED
</div>

<%
return;
}
%>

<div class="ticket">

<div class="ticket-header">

<div class="airline"><i class="fa-solid fa-plane"></i> VinsFly Airlines</div>

<div class="pnr">PNR : <%=rs.getString("pnr")%></div>

</div>

<div class="route">

<div class="city"><%=rs.getString("from_city")%></div>

<div class="flight">
Flight<br>
<b><%=rs.getString("flight_no")%></b>
</div>

<div class="city"><%=rs.getString("to_city")%></div>

</div>

<div class="info">

<div>
<div class="label">Departure</div>
<div class="value"><%=sdf.format(rs.getTimestamp("depart_date"))%></div>
</div>

<div>
<div class="label">Arrival</div>
<div class="value"><%=sdf.format(rs.getTimestamp("arrival_date"))%></div>
</div>

<div>
<div class="label">Class</div>
<div class="value">Economy</div>
</div>

<div>
<div class="label">Status</div>
<div class="value"><%=status%></div>
</div>

</div>

<div class="passengers">

<h3>Passengers</h3>

<table>

<tr>
<th>No</th>
<th>Name</th>
<th>Passport</th>
<th>Seat</th>
<th>Boarding</th>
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

<td><%=rs2.getString("f_name")%> <%=rs2.getString("l_name")%></td>

<td><%=rs2.getString("passport")%></td>

<td><b><%=rs2.getString("seat_no")%></b></td>

<td><%=sdf.format(rs2.getTimestamp("boarding_time"))%></td>

</tr>

<%
}
%>

</table>

</div>

<div class="footer">

<div class="barcode">
|||| ||| |||| ||| ||||
</div>

<button class="btn" onclick="downloadTicket()">Download Ticket</button>

</div>

</div>

<%
}
%>

</body>
</html>