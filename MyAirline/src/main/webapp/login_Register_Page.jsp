<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page trimDirectiveWhitespaces="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login / Signup</title>
<link rel="stylesheet" href="Login_Style.css">
</head>

<body>

<%
String errorType = request.getParameter("error");
String msg = request.getParameter("msg");

if ("admin".equals(errorType)) {
%>
<div class="message-box show">
    <p class="error-msg">Invalid Admin Credentials</p>
</div>
<%
} else if ("user".equals(errorType)) {
%>
<div class="message-box show">
    <p class="error-msg">Invalid Passenger Details</p>
</div>
<%
} else if ("registered".equals(msg)) {
%>
<div class="message-box show">
    <p class="success-msg">Registration Successful. Please Login.</p>
</div>
<%
}
%>

<div class="container" id="container">

   <!-- User Login  -->
<div class="form-container sign-up-container">
   <form action="passenger/passenger_login.jsp" method="post">
        <div class="Logo_Design userDiv"> 
            <img src="images/user_logo.png" alt="User Icon" class="icon-circle user1">
        </div>

        <h2>User Login</h2>

        <input type="text" placeholder="Name" name="name" required class="in1">
        <input type="email" placeholder="Email" name="email" class="in1" required>
        <input type="password" placeholder="Password" name="password" class="in1" required>

        <div class="User_Buttun">
          <a href="passenger/passenger_register.jsp" class="User_reg">
   			 Register
		</a>

            <button type="submit">Login</button>
        </div>
    </form>
</div>

<!-- Admin login  -->
<div class="form-container sign-in-container">
<form action="admin/admin_login.jsp" method="post">
        <div class="Logo_Design"> 
            <img src="images/Admin_logo.png" alt="Admin Icon" class="icon-circle">
        </div>

        <h2>Admin Login</h2>

        <input type="email" placeholder="Email" name="email" required>
        <input type="password" placeholder="Password" name="password" required>

        <button type="submit">Login</button>
    </form>
</div>




<!-- OVERLAY -->
<div class="overlay-container">
    <div class="overlay">
        <div class="overlay-panel overlay-left">
            <h1>Welcome Back!</h1>
            <button class="ghost" id="signIn">Admin Login</button>
        </div>

        <div class="overlay-panel overlay-right">
            <h1>Hello, Friend!</h1>
            <p>New here? Create account</p>
            <button class="ghost" id="signUp">User Login</button>
        </div>
    </div>
</div>

<script src="Login_Script.js"></script>
</body>
</html>
