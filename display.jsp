<%@ page import="java.sql.*, myapp.DBConnection" %>
<%
  try (Connection con = DBConnection.getConnection();
       Statement s = con.createStatement();
       ResultSet rs = s.executeQuery("SELECT id, name, email FROM users")) {
      out.println("<h2>Users</h2><table border='1'><tr><th>ID</th><th>Name</th><th>Email</th></tr>");
      while (rs.next()) {
          out.println("<tr><td>" + rs.getInt("id") + "</td><td>" + rs.getString("name") + "</td><td>" + rs.getString("email") + "</td></tr>");
      }
      out.println("</table><p><a href='register.jsp'>Register</a></p>");
  } catch (SQLException e) {
      out.println("Error: " + e.getMessage());
  }
%>
