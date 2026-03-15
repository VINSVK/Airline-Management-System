<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
Connection con = (Connection)application.getAttribute("con");

/* ===== COUNTS ===== */
int airlineCount = 0;
int flightCount = 0;

/* Airline Count */
PreparedStatement ps1 = con.prepareStatement(
    "SELECT COUNT(*) FROM airline"
);
ResultSet rs1 = ps1.executeQuery();
if(rs1.next()){
    airlineCount = rs1.getInt(1);
}

/* Flight Count */
PreparedStatement ps2 = con.prepareStatement(
    "SELECT COUNT(*) FROM flight"
);
ResultSet rs2 = ps2.executeQuery();
if(rs2.next()){
    flightCount = rs2.getInt(1);
}

/* Total Passengers */
int passengerCount = 0;

PreparedStatement ps3 = con.prepareStatement(
"SELECT COUNT(*) FROM passenger"
);

ResultSet rs3 = ps3.executeQuery();

if(rs3.next()){
    passengerCount = rs3.getInt(1);
}


/* Total Earnings */
double totalEarnings = 0;

PreparedStatement ps4 = con.prepareStatement(
    "SELECT SUM(amount) FROM payment WHERE payment_status='SUCCESS'"
);

ResultSet rs4 = ps4.executeQuery();

if(rs4.next()){
    totalEarnings = rs4.getDouble(1);
}

/* ===== PIE CHART DATA ===== */
PreparedStatement psChart = con.prepareStatement(
    "SELECT a.airline_name, COUNT(f.flight_id) AS total " +
    "FROM airline a LEFT JOIN flight f " +
    "ON a.airline_id = f.airline_id " +
    "GROUP BY a.airline_name"
);

ResultSet rsChart = psChart.executeQuery();

String labels = "";
String data = "";

while(rsChart.next()){
    labels += "'" + rsChart.getString("airline_name") + "',";
    data += rsChart.getInt("total") + ",";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Admin Dashboard</title>

<!-- CSS -->
<link rel="stylesheet" href="/MyAirline/index.css">
<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="navbar1.css">

<!-- Font Awesome -->
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

</head>

<body>

<!-- ===== SIDEBAR ===== -->
<div class="sidebar">
    <h2>VinsFly Admin</h2>
    <ul>
        <li class="active">
            <a href="adminDashboard.jsp">
                <i class="fa-solid fa-chart-line"></i> Dashboard
            </a>
        </li>
        <li><a href="airlineManagement.jsp"><i class="fa-solid fa-plane"></i> Airline Management</a></li>
        <li><a href="flights_management.jsp"><i class="fa-solid fa-plane-departure"></i> Flights Management</a></li>
        <li><a href="schedule_flight.jsp"><i class="fa-solid fa-calendar-days"></i> scheduled Flights</a></li>
        <li><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
        <li><a href="logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<!-- ===== MAIN CONTENT ===== -->
<div class="main">

    <!-- ===== CARDS ===== -->
    <div class="cards">

        <div class="card">
            <div>
                <p>Available Airlines</p>
                <h3><%= airlineCount %></h3>
            </div>
            <i class="fa-solid fa-plane bg1"></i>
        </div>

        <div class="card">
            <div>
                <p>Available Flights</p>
                <h3><%= flightCount %></h3>
            </div>
            <i class="fa-solid fa-plane-departure bg2"></i>
        </div>

        <div class="card">
            <div>
               <p>Total Passengers</p>
				<h3><%= passengerCount %></h3>
            </div>
            <i class="fa-solid fa-users bg3"></i>
        </div>

        <div class="card">
            <div>
                <p>Total Earnings</p>
				<h3>₹<%= totalEarnings %></h3>
            </div>
            <i class="fa-solid fa-indian-rupee-sign bg4"></i>
        </div>

    </div>

    <!-- ===== CHARTS ===== -->
    <div class="charts">

        <div class="chart-box">
            <h3>Flights per Airline</h3>
            <canvas id="airlineChart"></canvas>
        </div>

    </div>

    <div class="footer">
        © 2024 VinsFly Airline | Admin Panel
    </div>

</div>

<!-- ===== PIE CHART SCRIPT ===== -->
<script>
const ctx = document.getElementById('airlineChart');

new Chart(ctx, {
    type: 'pie',
    data: {
        labels: [<%= labels %>],
        datasets: [{
            data: [<%= data %>]
        }]
    },
    options: {
        responsive: true
    }
});
</script>

</body>
</html>
