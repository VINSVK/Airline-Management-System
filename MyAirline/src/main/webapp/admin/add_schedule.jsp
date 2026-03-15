<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Schedule Flight</title>

<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="navbar1.css">
    <link rel="stylesheet" href="/MyAirline/index.css">
<link rel="stylesheet" href="add_schedule.css">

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

    <div class="auth">
        <a href="login_Register_Page.jsp" class="btn">
            Login
        </a>
    </div>
</header>
<!-- ===== HEADER END ===== -->


<div class="main">

    <h2 >Schedule Flight</h2>
    
	<p style="color:green;">
    Flight ID : <%= request.getParameter("flightId") %>
	</p>
	

    <form action="add_schedule_process.jsp" method="post">

    <input type="hidden" name="flightId"
           value="<%= request.getParameter("flightId") %>">

    <label>Source</label>
    <input type="text" name="source" required>

    <label>Destination</label>
    <input type="text" name="destination" required>

    <label>Arrival Date Time</label>
    <input type="datetime-local" name="arrival_dt" required>

    <label>Departure Date Time</label>
    <input type="datetime-local" name="departure_dt" required>

    <label>Economy Cost</label>
    <input type="number" name="cost_economy" required>

    <label>Business Cost</label>
    <input type="number" name="cost_business" required>

    <label>First Class Cost</label>
    <input type="number" name="cost_first" required>

    <button type="submit">Schedule Flight</button>

</form>
</div>

</body>
</html>
