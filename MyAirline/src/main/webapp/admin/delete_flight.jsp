<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String id = request.getParameter("id");

if(id != null){
    int flightId = Integer.parseInt(id);

    Connection con = (Connection)application.getAttribute("con");

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM flight WHERE flight_id = ?"
    );

    ps.setInt(1, flightId);
    ps.executeUpdate();
}

// after delete redirect
response.sendRedirect("flights_management.jsp");
%>
