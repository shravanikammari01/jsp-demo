<%@ page import="java.sql.*, myapp.DBConnection" %>
<%
  String name = request.getParameter("name");
  String email = request.getParameter("email");
  if (name == null || email == null) {
      out.println("Missing fields");
      return;
  }
  try (Connection con = DBConnection.getConnection();
       PreparedStatement ps = con.prepareStatement("INSERT INTO users (name, email) VALUES (?, ?)")) {
      ps.setString(1, name);
      ps.setString(2, email);
      ps.executeUpdate();
      out.println("<h3>Registered successfully</h3>");
      out.println("<a href='register.jsp'>Back</a> | <a href='display.jsp'>View users</a>");
  } catch (SQLException e) {
      out.println("Error: " + e.getMessage());
      e.printStackTrace(out);
  }
%>
