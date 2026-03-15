<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>VinsFly | Add Flight</title>

<link rel="stylesheet" href="admin.css">
<link rel="stylesheet" href="add_flight.css">
<link rel="stylesheet" href="navbar1.css">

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
<div class="main">

    <h2 class="form-title">Add Flight</h2>

    <p class="form-note">
        Airline ID :
        <b><%= request.getParameter("airlineId") %></b>
    </p>

    <div class="form-container">

        <form action="add_flight_process.jsp" method="post">

            <input type="hidden" name="airlineId"
                   value="<%= request.getParameter("airlineId") %>">

            <div class="form-row">
                <label>Flight Number</label>
                <input type="text" name="flight_no" required>
            </div>

            <div class="form-row">
                <label>Source</label>
                <input type="text" name="source" required>
            </div>

            <div class="form-row">
                <label>Destination</label>
                <input type="text" name="destination" required>
            </div>

            <div class="form-actions">
                <button class="btn-add">Add Flight</button>
                <a href="airlineManagement.jsp" class="btn-dark">Back</a>
            </div>

        </form>

    </div>

</div>

</body>
</html>
