<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, db.JavaBean" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Șterge Protagonist</title>

<style>

body {
    font-family: "Roboto", sans-serif;
    background: #f6f6f6;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 30px;
}

h1 {
    font-size: 28px;
    color: #0056b3;
    border-bottom: 3px solid #0056b3;
    padding-bottom: 8px;
    width: fit-content;
}

.container {
    width: 600px;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.1);
    margin-top: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #0056b3;
    color: white;
    padding: 10px;
}

td {
    border-bottom: 1px solid #ddd;
    padding: 8px;
    text-align: center;
}

button {
    margin-top: 20px;
    padding: 12px 20px;
    background: white;
    border: 2px solid #0056b3;
    color: #0056b3;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #0056b3;
    color: white;
}

.back-btn {
    margin-top: 20px;
    text-decoration: none;
    color: #0056b3;
    font-weight: bold;
}

</style>

</head>
<body>

<h1>🗑 Șterge Protagonist</h1>

<div class="container">

<form method="post">

<table>
<tr>
    <th>Select</th>
    <th>ID</th>
    <th>Nume</th>
    <th>Prenume</th>
</tr>

<%
    JavaBean jb = new JavaBean();
    jb.connect();

    ResultSet rs = jb.vedeTabela("protagonist");

    while(rs.next()) {
%>

<tr>
    <td><input type="checkbox" name="primarykey" value="<%= rs.getInt("idprotagonist") %>"></td>
    <td><%= rs.getInt("idprotagonist") %></td>
    <td><%= rs.getString("numeProtagonist") %></td>
    <td><%= rs.getString("prenumeProtagonist") %></td>
</tr>

<%
    }
%>

</table>

<button type="submit">Șterge protagoniștii selectați</button>

</form>

<%
    if (request.getParameterValues("primarykey") != null) {
        String[] ids = request.getParameterValues("primarykey");

        jb.stergeDateTabela(ids, "protagonist", "idprotagonist");

        out.println("<p style='color:green; font-weight:bold;'>✔ Protagoniști șterși cu succes!</p>");
    }

    jb.disconnect();
%>

<a href="index.html" class="back-btn">⬅ Înapoi la meniu</a>

</div>

</body>
</html>
