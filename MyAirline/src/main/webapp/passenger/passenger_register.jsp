<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Passenger Register</title>
<link rel="stylesheet" href="../passenger/passenger_register_Style.css">
</head>

<body>

<div class="register-container">

    <!-- ICON -->
    <div class="top-icon">
        <img src="../images/user_logo.png">
    </div>

    <h2>Passenger Registration</h2>

    <form action="passenger_register_action.jsp" method="post" class="grid-form">

        <input type="text" name="fname" placeholder="First Name" required>
        <input type="text" name="lname" placeholder="Last Name" required>

        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="phone" placeholder="Phone Number" required>

        <input type="password" name="password" placeholder="Password" required>
        <input type="date" name="dob" required>

        <textarea name="address" placeholder="Address"></textarea>

        <button type="submit">Register</button>

    </form>

</div>

</body>
</html>
