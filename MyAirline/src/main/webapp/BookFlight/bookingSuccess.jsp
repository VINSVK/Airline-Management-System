<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%

Connection con = (Connection)application.getAttribute("con");

int booking_id = 0;
String pnr = "";

try{

/* ================= CUSTOMER DATA ================= */

String cust_fname = request.getParameter("cust_fname");
String cust_lname = request.getParameter("cust_lname");
String telephone = request.getParameter("telephone");
String address = request.getParameter("address");
String city = request.getParameter("city");
String postal = request.getParameter("postal");
String country = request.getParameter("country");
String email = request.getParameter("email");

/* ================= ITINERARY ================= */

String trip_type = request.getParameter("trip_type");
String flight_no = request.getParameter("flight_no");
String class_type = request.getParameter("class_type");
String from_city = request.getParameter("from_city");
String to_city = request.getParameter("to_city");

String depart_date = request.getParameter("depart_date");
String arrival_date = request.getParameter("arrival_date");

/* ================= PAYMENT ================= */

String payment_method = request.getParameter("pay_method");
String account_holder = request.getParameter("payer_name");
String payment_ref = request.getParameter("payment_id");

String amountStr = request.getParameter("amount");
double amount = 0;

if(amountStr != null && !amountStr.equals("")){
    amount = Double.parseDouble(amountStr);
}

/* ================= INSERT BOOKING ================= */

String bookingSQL =
"INSERT INTO bookings (cust_fname,cust_lname,telephone,address,city,postal,country,email,"+
"trip_type,flight_no,class_type,from_city,to_city,depart_date,arrival_date,status) "+
"VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

PreparedStatement pst = con.prepareStatement(bookingSQL,Statement.RETURN_GENERATED_KEYS);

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

pst.setTimestamp(14,Timestamp.valueOf(depart_date));
pst.setTimestamp(15,Timestamp.valueOf(arrival_date));

pst.setString(16,"PENDING");

pst.executeUpdate();

ResultSet rs = pst.getGeneratedKeys();

if(rs.next()){
    booking_id = rs.getInt(1);
}

/* ================= GENERATE PNR ================= */

String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
StringBuilder pnrBuilder = new StringBuilder();

for(int i=0;i<6;i++){
    int index = (int)(Math.random()*chars.length());
    pnrBuilder.append(chars.charAt(index));
}

pnr = pnrBuilder.toString();

/* ================= UPDATE BOOKING ================= */

String updateSQL =
"UPDATE bookings SET pnr=?,status=? WHERE booking_id=?";

PreparedStatement pstUpdate = con.prepareStatement(updateSQL);

pstUpdate.setString(1,pnr);
pstUpdate.setString(2,"CONFIRMED");
pstUpdate.setInt(3,booking_id);

pstUpdate.executeUpdate();

/* ================= INSERT PAYMENT ================= */

String paymentSQL =
"INSERT INTO payment (booking_id,payment_method,account_holder,amount,payment_ref,payment_status) VALUES (?,?,?,?,?,?)";

PreparedStatement pst3 = con.prepareStatement(paymentSQL);

pst3.setInt(1,booking_id);
pst3.setString(2,payment_method);
pst3.setString(3,account_holder);
pst3.setDouble(4,amount);
pst3.setString(5,payment_ref);
pst3.setString(6,"SUCCESS");

pst3.executeUpdate();

/* ================= BOARDING TIME ================= */

Timestamp departTime = Timestamp.valueOf(depart_date);
Timestamp boardingTime = new Timestamp(departTime.getTime() - (30*60*1000));


int maxSeats = 56; // Maximum passengers per flight

//flight_no आणि class_type वर check
String checkSeatsSQL = "SELECT COUNT(*) AS booked FROM passenger p "
                  + "JOIN bookings b ON p.booking_id = b.booking_id "
                  + "WHERE b.flight_no=?";

PreparedStatement psCheck = con.prepareStatement(checkSeatsSQL);
psCheck.setString(1, flight_no);

ResultSet rsCheck = psCheck.executeQuery();
int bookedSeats = 0;
if(rsCheck.next()){
 bookedSeats = rsCheck.getInt("booked");
}
rsCheck.close();
psCheck.close();

//Count passengers in current booking
int numPassengers = 0;
for(int i=1;i<=5;i++){  // तुम्ही form मध्ये 5 fields वापरतोस
 String pfname = request.getParameter("pfname"+i);
 if(pfname!=null && !pfname.trim().equals("")) numPassengers++;
}

//Check seat limit
if(bookedSeats + numPassengers > maxSeats){
 out.println("<h3>Error: Not enough seats available for this flight. Max 56 passengers allowed.</h3>");
 return;
}

/* ================= INSERT PASSENGERS ================= */

String passengerSQL =
"INSERT INTO passenger (booking_id,f_name,l_name,dob,passport,visa_exp,seat_no,boarding_time) VALUES (?,?,?,?,?,?,?,?)";

PreparedStatement pst2 = con.prepareStatement(passengerSQL);

for(int i=1;i<=5;i++){

String pfname = request.getParameter("pfname"+i);
String plname = request.getParameter("plname"+i);
String passport = request.getParameter("passport"+i);
String visa_exp = request.getParameter("visa_exp"+i);
String dob = request.getParameter("dob"+i);

if(pfname!=null && !pfname.trim().equals("")){

/* GENERATE SEAT */

int row = (int)(Math.random()*30)+1;
char seatLetter = (char)('A' + (int)(Math.random()*6));
String seat = row + "" + seatLetter;

pst2.setInt(1,booking_id);
pst2.setString(2,pfname);
pst2.setString(3,plname);

if(dob!=null && !dob.equals(""))
pst2.setDate(4,Date.valueOf(dob));
else
pst2.setNull(4,Types.DATE);

pst2.setString(5,passport);

if(visa_exp!=null && !visa_exp.equals(""))
pst2.setDate(6,Date.valueOf(visa_exp));
else
pst2.setNull(6,Types.DATE);

pst2.setString(7,seat);
pst2.setTimestamp(8,boardingTime);

pst2.executeUpdate();

}

}

%>

<!DOCTYPE html>
<html>
<head>
<title>Booking Successful</title>
<link rel="stylesheet" href="bookingSuccess.css">
</head>

<body>

<div class="success-container">

<h2>Booking Successful ✈️</h2>

<p><b>Booking ID :</b></p>
<h1><%= booking_id %></h1>

<p><b>PNR :</b></p>
<h2><%= pnr %></h2>

<p>Status : <b>CONFIRMED</b></p>

<a href="/MyAirline/index.jsp">Go Home</a>

</div>

</body>
</html>

<%

}catch(Exception e){

out.println("<h3>Error : "+e.getMessage()+"</h3>");

}

%>