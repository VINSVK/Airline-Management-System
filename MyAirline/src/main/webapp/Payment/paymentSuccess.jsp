<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
Connection con = (Connection)application.getAttribute("con");

int booking_id = 0;

try {

String cust_fname = request.getParameter("cust_fname");
String cust_lname = request.getParameter("cust_lname");
String telephone = request.getParameter("telephone");
String address = request.getParameter("address");
String city = request.getParameter("city");
String postal = request.getParameter("postal");
String country = request.getParameter("country");
String email = request.getParameter("email");

String trip_type = request.getParameter("trip_type");
String flight_no = request.getParameter("flight_no");
String class_type = request.getParameter("class_type");
String from_city = request.getParameter("from_city");
String to_city = request.getParameter("to_city");
String depart_date = request.getParameter("depart_date");
String arrival_date = request.getParameter("arrival_date");
String comment = request.getParameter("comment");

/* PAYMENT */
String payment_method = request.getParameter("pay_method");

String amountStr = request.getParameter("amount");
double amount = 0;

if(amountStr != null && !amountStr.isEmpty()){
    amount = Double.parseDouble(amountStr);
}

/* INSERT BOOKING */
String bookingSQL =
"INSERT INTO bookings (cust_fname,cust_lname,telephone,address,city,postal,country,email,"+
"trip_type,flight_no,class_type,from_city,to_city,depart_date,arrival_date,comment) "+
"VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

PreparedStatement pst =
con.prepareStatement(bookingSQL, Statement.RETURN_GENERATED_KEYS);

pst.setString(1,cust_fname);
pst.setString(2,cust_lname);
pst.setString(3,telephone);
pst.setString(4,address);
pst.setString(5,city);
pst.setString(6,postal);
pst.setString(7,country);
pst.setString(8,email);
pst.setString(9,trip_type);
pst.setString(10,flight_no);
pst.setString(11,class_type);
pst.setString(12,from_city);
pst.setString(13,to_city);
pst.setDate(14,(depart_date!=null && !depart_date.isEmpty()) ? Date.valueOf(depart_date) : null);
pst.setDate(15,(arrival_date!=null && !arrival_date.isEmpty()) ? Date.valueOf(arrival_date) : null);
pst.setString(16,comment);

pst.executeUpdate();

ResultSet rs = pst.getGeneratedKeys();
if(rs.next()){
    booking_id = rs.getInt(1);
}

/* INSERT PAYMENT */

String paymentSQL =
"INSERT INTO payment (booking_id,payment_method,amount,payment_status) VALUES (?,?,?,?)";

PreparedStatement pst3 = con.prepareStatement(paymentSQL);

pst3.setInt(1, booking_id);
pst3.setString(2, payment_method);
pst3.setDouble(3, amount);
pst3.setString(4, "SUCCESS");

pst3.executeUpdate();
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment Successful</title>
</head>

<body style="text-align:center;margin-top:120px;font-family:Poppins">

<h2>Payment & Booking Successful ✅</h2>

<p>Your Booking ID :</p>

<h1><%= booking_id %></h1>

<a href="/MyAirline/index.jsp">Go Home</a>

</body>
</html>

<%
}catch(Exception e){
%>

<h3>Error</h3>
<p><%= e.getMessage() %></p>

<%
}
%>