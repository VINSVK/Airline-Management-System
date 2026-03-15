<%@ include file="../db/dbconnection.jsp" %>
<%@ page import="java.sql.*" %>

<%
String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
String dob = request.getParameter("dob");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String password = request.getParameter("password");
String address = request.getParameter("address");

Connection con = (Connection)application.getAttribute("con");

/* Check already registered */
PreparedStatement check = con.prepareStatement(
		"SELECT * FROM customer WHERE email_id=?"
);
check.setString(1, email);
ResultSet rs = check.executeQuery();

if(rs.next()) {
    response.sendRedirect("passenger_register.jsp?error=exists");
} else {
	PreparedStatement ps = con.prepareStatement(
		    "INSERT INTO customer (first_name, last_name, birth_date, email_id, phone, address, user_password) VALUES (?,?,?,?,?,?,?)"
		);

		ps.setString(1, fname);        // first_name
		ps.setString(2, lname);        // last_name
		ps.setString(3, dob);          // birth_date
		ps.setString(4, email);        // email_id
		ps.setString(5, phone);        // phone
		ps.setString(6, address);      // address
		ps.setString(7, password);     // user_password

	
    ps.executeUpdate();
    response.sendRedirect("../login_Register_Page.jsp?msg=registered");
}
%>
