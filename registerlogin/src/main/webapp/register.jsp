<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>
</head>
<body>

<h1 style="text-align:center;">REGISTRATION FORM USING JSP SERVLET AND JDBC</h1>

<form action="regForm" method="post">
Name: <input type="text" name="n"><br><br>
Email: <input type="text" name="e"><br><br>
Password: <input type="text" name="p"><br><br>

Gender:
<input type="radio" name="g" value="m">Male
<input type="radio" name="g" value="f">Female
<br><br>

City:
<select name="city">
<option>Select City</option>
<option>Lucknow</option>
<option>Varanasi</option>
<option>Delhi</option>
<option>Pune</option>
</select>
<br><br>

<input type="submit" value="Save">
</form>

<h1>DESCRIPTION OF REGISTRATION DATA</h1>

<table border="3">
<tr>
<td>NAME</td>
<td>Email</td>
<td>Password</td>
<td>Gender</td>
<td>City</td>
</tr>

<%
Class.forName("org.mariadb.jdbc.Driver");

Connection con = DriverManager.getConnection(
    "jdbc:mariadb://localhost:3307/jdbc", "root", "");

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM reg");

while(rs.next()){
%>

<tr>
<td><%= rs.getString(1) %></td>
<td><%= rs.getString(2) %></td>
<td><%= rs.getString(3) %></td>
<td><%= rs.getString(4) %></td>
<td><%= rs.getString(5) %></td>
</tr>

<%
}

rs.close();
st.close();
con.close();
%>

</table>

</body>
</html>