<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
if (session.getAttribute("passenger_id") == null) {
    response.sendRedirect("../login_Register_Page.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>VinsFly</title>
   <link rel="stylesheet" href="../index.css">
   <link rel="stylesheet" href="../navbar1.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body>

<!-- HEADER -->
<header class="navbar1">
    <div class="logo1">
        <img src="/MyAirline/images/VinsFly.png" alt="vinsFly" class="vinsfly-logo1">
    </div>


    <nav>
        <a href="passenger_dashboard.jsp">HOME</a>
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

<!-- HERO SECTION -->
<section class="hero">
    <img src="../images/plane.jpg" class="hero-img" alt="Plane">
</section>

<!-- BOOK FLIGHT -->
<section class="booking">
  <div class="tabs">
    <button class="active" type="button">Book A Flight</button>
    <button type="button" onclick="window.location.href='flightStatus.jsp'">
        Flight Status
    </button>
</div>

 <form method="post" action="/MyAirline/BookFlight/searchResults.jsp" class="booking-form">
    <div class="input-box">
        <label>From</label>
        <input type="text" name="from" placeholder="Your Location" required>
    </div>
    <div class="input-box">
        <label>To</label>
        <input type="text" name="to" placeholder="Destination" required>
    </div>          
    <button class="search-btn">Search Flights</button>
</form>


<!-- EXPLORE -->
<section class="explore">
    <h2>Explore New Places</h2>

    <div class="cards">
        <div class="card">
            <img src="../images/agra.jpg">
            <p>Agra</p>
        </div>

        <div class="card">
            <img src="../images/kolkata.jpg">
            <p>Kolkata</p>
        </div>

        <div class="card">
            <img src="../images/agra.jpg">
            <p>Agra</p>
        </div>

 <div class="card">
            <img src="../images/kolkata.jpg">
            <p>Kolkata</p>
        </div>
    </div>
</section>

<!-- INFO -->
<section class="info">
    <div class="info-container">
        <div class="info-image">
            <img src="../images/person_img.png" alt="Travel Image">
        </div>

        <div class="info-text">
            <h2>Start Planning Your Next Trip</h2>

            <div class="features">
                <div>
                    <h4>Relax in Total Comfort</h4>
						<p>Spacious seating and a peaceful atmosphere designed for your comfort.</p>

                </div>

                <div>
                    <h4>Elevate Your Experience</h4>
                    <p>Premium amenities and assistance.</p>
                </div>

                <div>
                    <h4>A Welcoming Space</h4>
                    <p>Perfect for families and children.</p>
                </div>

                <div>
                    <h4>A Culinary Delight</h4>
                    <p>International cuisines and beverages.</p>
                </div>
            </div>
        </div>
    </div>
</section>


<!-- FOOTER -->
<footer>
    <!-- LEFT -->
    <div class="footer-left">
        <img src="../images/VIns(White).png" alt="Vinay Airline Logo" class="footer-logo">
        <p class="tagline">
            Fly smarter. Travel better. Experience comfort above the clouds.
        </p>
        <p class="copyright">
            © 2024 Vinay Airline. All rights reserved.
        </p>
    </div>

    <!-- CENTER -->
    <div class="footer-center">
        <h4>INFORMATION</h4>
        <a href="#">Home</a>
        <a href="#">About Us</a>
        <a href="#">My Flights</a>
        <a href="#">Feedback</a>
        <a href="#">Terms & Conditions</a>
    </div>

    <!-- RIGHT -->
    <div class="footer-right">
        <h4>CONTACT</h4>
        <p>Email: jetsetfly2024@gmail.com</p>
        <p>Support: +91 98765 43210</p>
        <p>Available 24×7</p>

        <div class="social">
            <i class="fab fa-facebook"></i>
            <i class="fab fa-twitter"></i>
            <i class="fab fa-instagram"></i>
            <i class="fab fa-linkedin"></i>
        </div>
    </div>
</footer>

</body>
</html>
