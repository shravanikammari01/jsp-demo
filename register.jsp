<%@ page import="myapp.DBConnection" %>
<%
    // ensure table exists
    DBConnection.init();
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Register</title></head>
<body>
  <h2>Register</h2>
  <form action="insert.jsp" method="post">
    Name: <input name="name" required/><br/>
    Email: <input name="email" type="email" required/><br/>
    <button type="submit">Submit</button>
  </form>
  <p><a href="display.jsp">View users</a></p>
</body>
</html>
