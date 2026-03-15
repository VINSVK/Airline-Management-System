<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/airline_db", "root","@Vinayak123#" );
    application.setAttribute("con", con);
} catch(Exception e) {
    out.println("Database Connection Error: " + e.getMessage());
}
%>
