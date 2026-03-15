<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

Connection con = (Connection)application.getAttribute("con");

if(con == null){
    out.println("DB Connection not initialized");
    return;
}

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM admin WHERE email=? AND password=?"
);

ps.setString(1, email);
ps.setString(2, password);

ResultSet rs = ps.executeQuery();

if(rs.next()){

    // ✅ EXACT column names from DB
    session.setAttribute("adminId", rs.getInt("admin_id"));
    session.setAttribute("adminName", rs.getString("user_name"));
    session.setAttribute("adminEmail", rs.getString("email"));

    response.sendRedirect("adminDashboard.jsp");

}else{
    response.sendRedirect("../login_Register_Page.jsp?error=admin");
}
%>
