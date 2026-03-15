<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Flights | JetSetFly</title>
    <link rel="stylesheet" href="my_flights.css">
</head>

<body>

<header class="navbar">
    <div class="logo">JetSetFly</div>

    <nav>
        <a href="#">HOME</a>
        <a href="#" class="active">MY FLIGHTS</a>
        <a href="#">ABOUT</a>
        <a href="#">FEEDBACK</a>
    </nav>

    <a href="#" class="btn">Logout</a>
</header>

<section class="hero">
    <h1>My Flights</h1>
    <p>View your upcoming and completed journeys</p>
</section>

<section class="container">

    <h2>Upcoming Flights</h2>

    <div class="flight-card">
        <div>
            <h3>Pune → Delhi</h3>
            <p>Flight No: JF-203</p>
            <p>Date: 25 Jan 2026</p>
            <p class="status confirmed">Confirmed</p>
        </div>
        <div class="actions">
            <button>View Ticket</button>
            <button class="cancel">Cancel</button>
        </div>
    </div>

    <h2>Completed Flights</h2>

    <div class="flight-card completed">
        <div>
            <h3>Mumbai → Kolkata</h3>
            <p>Flight No: JF-118</p>
            <p>Date: 12 Dec 2025</p>
            <p class="status completed">Completed</p>
        </div>
        <div class="actions">
            <button>Download Invoice</button>
        </div>
    </div>

</section>

<footer>
    © 2024 JetSetFly. All rights reserved.
</footer>

</body>
</html>
