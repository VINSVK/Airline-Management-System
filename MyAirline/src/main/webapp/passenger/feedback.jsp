<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>



<%
String msg = request.getParameter("msg");
if("success".equals(msg)){
%>

<p style="color:green;text-align:center;">
Feedback submitted successfully!
</p>

<%
}
%>

<!DOCTYPE html>
<html>
<head>

<title>VinsFly | Feedback</title>

<link rel="stylesheet" href="feedback.css">
<link rel="stylesheet" href="index.css">



<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

</head>

<body>


<!-- FEEDBACK SECTION -->

<section class="feedback-section">

<div class="feedback-container">

<h2>Share Your Experience</h2>

<p>Your feedback helps us improve our airline services.</p>

<form action="saveFeedback.jsp" method="post">

<div class="input-group">

<label>Name</label>

<input type="text" name="name" placeholder="Enter your name" required>

</div>


<div class="input-group">

<label>Email</label>

<input type="email" name="email" placeholder="Enter your email" required>

</div>


<div class="input-group">

<label>Message</label>

<textarea name="message" placeholder="Write your feedback..." required></textarea>

</div>


<button type="submit" class="submit-btn">

<i class="fa-solid fa-paper-plane"></i>
Submit Feedback

</button>

</form>

</div>

</section>

</body>
</html>