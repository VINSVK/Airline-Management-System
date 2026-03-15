<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ include file="../db/dbconnection.jsp" %>

<%
    // SESSION PROTECTION
    Integer adminId = (Integer) session.getAttribute("adminId");
    if(adminId == null){
        response.sendRedirect("../login_Register_Page.jsp");
        return;
    }

    // GET FORM PARAMETERS
    String userName = request.getParameter("user_name");
    String email = request.getParameter("email");
    String password = request.getParameter("password"); // optional

    // CHECK REQUIRED FIELDS
    if(userName == null || userName.trim().isEmpty() ||
       email == null || email.trim().isEmpty()) {
        out.println("<p style='color:red;'>Name and Email are required!</p>");
        return;
    }

    Connection con = (Connection)application.getAttribute("con");
    if(con == null){
        out.println("<p style='color:red;'>Database connection not found!</p>");
        return;
    }

    try {
        PreparedStatement ps;

        if(password != null && !password.trim().isEmpty()){
            // Update password too
            ps = con.prepareStatement(
                "UPDATE admin SET user_name=?, email=?, password=? WHERE admin_id=?"
            );
            ps.setString(1, userName.trim());
            ps.setString(2, email.trim());
            ps.setString(3, password.trim());
            ps.setInt(4, adminId);
        } else {
            // Keep old password
            ps = con.prepareStatement(
                "UPDATE admin SET user_name=?, email=? WHERE admin_id=?"
            );
            ps.setString(1, userName.trim());
            ps.setString(2, email.trim());
            ps.setInt(3, adminId);
        }

        int updated = ps.executeUpdate();

        if(updated > 0){
            // Update session
            session.setAttribute("adminName", userName.trim());
            session.setAttribute("adminEmail", email.trim());
            
            response.sendRedirect("profile.jsp?msg=updated");
        } else {
            out.println("<p style='color:red;'>Update failed. Please try again.</p>");
        }

        ps.close();
    } catch(SQLException e) {
        out.println("<p style='color:red;'>Database Error: " + e.getMessage() + "</p>");
    }
%>
