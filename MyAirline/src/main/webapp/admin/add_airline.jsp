<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Add Airline</title>

<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="add_airline.css">
<link rel="stylesheet" href="navbar1.css">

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
        <li><a href="#"><i class="fa fa-users"></i> Passenger List</a></li>
        <li><a href="feedback.jsp"><i class="fa fa-comments"></i> Feedback</a></li>
        <li><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="/MyAirline/login_Register_Page.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="main1">

    <h2 class="form-title">Add New Airline</h2>
    <p class="form-note">Fill airline details and click Add Airline</p>

    <div class="form-container">

        <form action="add_airline_action.jsp" method="post">

            <div class="form-row">
                <label>Airline Name</label>
                <input type="text" name="airline_name" placeholder="Enter Airline Name" required>
            </div>

            <div class="form-row">
                <label>Airline Code</label>
                <input type="text" name="airline_code" placeholder="Ex: IND, EMR" required>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-add">
                    <i class="fa fa-plane"></i> Add Airline
                </button>

                <a href="airlineManagement.jsp" class="btn-dark">Cancel</a>
            </div>

        </form>

    </div>

    <div class="footer">
        © 2024 VinsFly Airline | Admin Panel
    </div>

</div>

</body>
</html>
