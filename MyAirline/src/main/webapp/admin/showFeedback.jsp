<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="navbar1.css">
<%
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM feedback ORDER BY feedback_date DESC"
);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>

<html>
<head>

<title>Admin | User Feedback</title>

<style>

/**{
margin:0;
padding:0;
box-sizing:border-box;
font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
} 

body{
background: linear-gradient(135deg,#0f2027,#203a43,#2c5364);
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
}
*/

.container{
width:90%;
max-width:1200px;
background:white;
padding:40px;
border-radius:12px;
box-shadow:0 10px 40px rgba(0,0,0,0.3);
margin-left : 233px;
}

h2{
text-align:center;
margin-bottom:30px;
color:#333;
font-weight:600;
}

table{
width:100%;
border-collapse:collapse;
overflow:hidden;
border-radius:8px;
}

thead{
background:#007BFF;
color:white;
}

th{
padding:14px;
font-size:15px;
letter-spacing:0.5px;
}

td{
padding:12px;
color:#444;
}

tbody tr{
border-bottom:1px solid #eee;
transition:0.3s;
}

tbody tr:nth-child(even){
background:#f7f9fc;
}

tbody tr:hover{
background:#eaf3ff;
transform:scale(1.01);
}

td:nth-child(4){
max-width:300px;
word-wrap:break-word;
text-align:left;
}

</style>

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
        <li ><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
        <li><a href="schedule_flight.jsp"><i class="fa fa-calendar"></i> scheduled Flights</a></li>
        <li><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li class="active"><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="/MyAirline/login_Register_Page.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<div class="container">

<h2> User Feedback List</h2>

<table>

<thead>
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Message</th>
<th>Date</th>
</tr>
</thead>

<tbody>

<%
while(rs.next()){
%>

<tr>

<td><%= rs.getInt("feedback_id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("message") %></td>
<td><%= rs.getString("feedback_date") %></td>

</tr>

<%
}
%>

</tbody>

</table>

</div>

</body>
</html>
