<%@ include file="../db/dbconnection.jsp" %>
<%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = (Connection)application.getAttribute("con");

PreparedStatement ps = con.prepareStatement(
    "DELETE FROM airline WHERE airline_id=?"
);
ps.setInt(1, id);
ps.executeUpdate();

response.sendRedirect("airlineManagement.jsp");
%>
