<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Secure Payment - VinsFly</title>

<link rel="stylesheet" href="/MyAirline/index.css">
<link rel="stylesheet" href="payment.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>

<body>

<%
/* ===== PASSENGER COUNT ===== */

int passengerCount = 0;

for(int i = 1; i <= 5; i++){

    String fname = request.getParameter("pfname" + i);
    String lname = request.getParameter("plname" + i);

    if(fname != null && lname != null){

        fname = fname.trim();
        lname = lname.trim();

        if(!fname.isEmpty() && !lname.isEmpty()){
            passengerCount++;
        }
    }
}

/* ===== PASSENGER VALIDATION ===== */

if(passengerCount == 0){
    response.sendRedirect("../BookFlight/bookFlight.jsp?error=passenger");
    return;
}



String classType = request.getParameter("class_type");

int eco = 0, bus = 0, fir = 0;

if(request.getParameter("eco_price") != null)
eco = Integer.parseInt(request.getParameter("eco_price"));

if(request.getParameter("bus_price") != null)
bus = Integer.parseInt(request.getParameter("bus_price"));

if(request.getParameter("first_price") != null)
fir = Integer.parseInt(request.getParameter("first_price"));

int pricePerPassenger = 0;

if("Economy".equals(classType)) pricePerPassenger = eco;
else if("Business".equals(classType)) pricePerPassenger = bus;
else if("First".equals(classType)) pricePerPassenger = fir;

int totalAmount = passengerCount * pricePerPassenger;
%>

<div class="payment-wrapper">

<div class="payment-card">

<h2>Secure Payment</h2>

<div class="summary-box">
<p><span>Passengers:</span> <%= passengerCount %></p>
<p><span>Class:</span> <%= classType %></p>
<p><span>Price / Passenger:</span> ₹ <%= pricePerPassenger %></p>
<hr>
<h3>Total Amount: ₹ <%= totalAmount %></h3>
</div>

<!-- ================= PAYMENT FORM ================= -->

<form action="../BookFlight/bookingSuccess.jsp" method="post">

<%
/* ================= FORWARD ALL PREVIOUS DATA ================= */

java.util.Enumeration<String> params = request.getParameterNames();

while(params.hasMoreElements()){

String p = params.nextElement();
String v = request.getParameter(p);
%>

<input type="hidden" name="<%=p%>" value="<%=v%>">

<%
}
%>

<input type="hidden" name="amount" value="<%= totalAmount %>">

<!-- ================= PAYMENT METHOD ================= -->

<div class="method-section">

<h3>Select Payment Method</h3>

<label>
<input type="radio" name="pay_method" value="UPI" checked> UPI
</label>

<label>
<input type="radio" name="pay_method" value="CARD"> Card
</label>

<label>
<input type="radio" name="pay_method" value="NETBANKING"> Net Banking
</label>

</div>

<!-- ================= ACCOUNT HOLDER ================= -->

<div class="input-field">
<label>Account Holder Name</label>
<input type="text" name="payer_name" placeholder="Enter Account Holder Name" required>
</div>

<!-- ================= PAYMENT REF ================= -->

<div class="input-field">
<label>Payment Reference</label>
<input type="text" name="payment_id" placeholder="UPI ID / Card No / Bank Ref No" required>
</div>

<!-- ================= PAY BUTTON ================= -->

<button type="submit" class="pay-btn">
PAY ₹ <%= totalAmount %>
</button>

</form>

</div>
</div>

</body>
</html>