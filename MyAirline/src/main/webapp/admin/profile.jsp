<%@ page contentType="text/html; charset=UTF-8" %>

<%
    String adminName = (String) session.getAttribute("adminName");
    String adminEmail = (String) session.getAttribute("adminEmail");

    if (adminEmail == null) {
        response.sendRedirect("../login_Register_Page.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>

    <link rel="stylesheet" href="admin.css">
        <link rel="stylesheet" href="profile.css">
    

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <script>
        if (window.location.search.includes("msg=updated")) {
            window.history.replaceState({}, document.title, window.location.pathname);
        }
    </script>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2><%= adminName %></h2>
    <ul>
        <li><a href="adminDashboard.jsp"><i class="fa fa-chart-line"></i> Dashboard</a></li>
        <li><a href="airlineManagement.jsp"><i class="fa fa-plane"></i> Airline Management</a></li>
        <li><a href="flights_management.jsp"><i class="fa fa-plane-departure"></i> Flights Management</a></li>
        <li><a href="schedule_flight.jsp"><i class="fa fa-calendar"></i> scheduled Flights</a></li>
        <li><a href="passengerList.jsp"><i class="fa-solid fa-users"></i> Passenger List</a></li>
        <li><a href="showFeedback.jsp"><i class="fa-solid fa-comments"></i> Feedback</a></li>
        <li class="active"><a href="profile.jsp"><i class="fa fa-user"></i> Profile</a></li>
        <li><a href="logout.jsp"><i class="fa fa-right-from-bracket"></i> Logout</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="main">
    <div class="profile-card">
        <h1>Profile</h1>

        <%
            String msg = request.getParameter("msg");
            if ("updated".equals(msg)) {
        %>
            <p class="pstyle">Profile Updated Successfully</p>
        <%
            }
        %>

        <form action="updateProfile.jsp" method="post">
            <input type="text" name="user_name"
                   value="<%= adminName != null ? adminName : "" %>" required>

            <input type="email" name="email"
                   value="<%= adminEmail != null ? adminEmail : "" %>" required>

            <input type="password" name="password"
                   placeholder="New Password (leave blank to keep current)">

            <button type="submit" class="btn-save">
                <i class="fa fa-save"></i> Update Profile
            </button>
        </form>
    </div>
</div>

</body>
</html>
