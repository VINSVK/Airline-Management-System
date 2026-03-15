<%@ page import="java.sql.*" %> 
<%@ include file="../db/dbconnection.jsp" %>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

// Input validation
if(email == null || password == null){
    response.sendRedirect("../login_Register_Page.jsp?error=user");
    return;
}

Connection con = (Connection)application.getAttribute("con");

if(con == null){
    out.println("Database connection not initialized");
    return;
}

// ✅ Corrected query for 'customer' table
PreparedStatement ps = con.prepareStatement(
    "SELECT customer_id, first_name, last_name FROM customer WHERE email_id=? AND user_password=?"
);

ps.setString(1, email.trim());
ps.setString(2, password.trim());

ResultSet rs = ps.executeQuery();

if(rs.next()){
    // Set session attributes
    session.setAttribute("passengerId", rs.getInt("customer_id"));
    session.setAttribute("passengerEmail", email);

    String fullName = rs.getString("first_name") + " " + rs.getString("last_name");
    session.setAttribute("passengerName", fullName);

    response.sendRedirect("../index.jsp");
} else {
    response.sendRedirect("../login_Register_Page.jsp?error=user");
}

rs.close();
ps.close();
%>