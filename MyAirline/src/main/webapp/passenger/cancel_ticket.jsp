<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%

int booking_id = Integer.parseInt(request.getParameter("booking_id"));

Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
"UPDATE bookings SET status='CANCELLED' WHERE booking_id=?"
);

ps.setInt(1,booking_id);

int result = ps.executeUpdate();

if(result>0){
%>

<h2 style="color:red;text-align:center;margin-top:100px;">
Ticket Cancelled Successfully
</h2>

<%
}else{
%>

<h2 style="color:red;text-align:center;margin-top:100px;">
Cancel Failed
</h2>

<%
}
%>