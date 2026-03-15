<%@ page import="java.sql.*" %>

<%

Connection con = (Connection)application.getAttribute("con");

String name = request.getParameter("name");
String email = request.getParameter("email");
String message = request.getParameter("message");

try{

String query = "INSERT INTO feedback(name,email,message) VALUES(?,?,?)";

PreparedStatement ps = con.prepareStatement(query);

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,message);

int i = ps.executeUpdate();

if(i>0){
out.println("Feedback Saved Successfully");
}else{
out.println("Feedback Not Saved");
}

}catch(Exception e){
out.println("Error : "+e);
}

%>