<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, db.JavaBean" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Vizualizare Filme</title>

<style>

body {
    font-family: "Roboto", sans-serif;
    background: #f6f6f6;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
    margin: 0;
    padding: 30px;
    color: #333;
}

h1 {
    font-size: 28px;
    font-weight: 700;
    color: #0056b3;
    border-bottom: 3px solid #0056b3;
    padding-bottom: 8px;
    width: fit-content;
    margin-bottom: 30px;
}

.table-container {
    width: 90%;
    max-width: 900px;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.08);
    text-align: center;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

th {
    background-color: #0056b3;
    color: white;
    padding: 12px;
    font-size: 16px;
}

td {
    border-bottom: 1px solid #ddd;
    padding: 10px;
    text-align: center;
}

tr:hover {
    background: #e6f0ff;
}

/* Buton înapoi */
.back-btn {
    margin-top: 25px;
    padding: 12px 20px;
    background: white;
    border: 2px solid #0056b3;
    border-radius: 8px;
    color: #0056b3;
    font-weight: bold;
    text-decoration: none;
    transition: 0.25s;
}

.back-btn:hover {
    background: #0056b3;
    color: white;
}

</style>
</head>

<body>

<h1>🎬 Lista Filmelor</h1>

<div class="table-container">

<%
    JavaBean jb = new JavaBean();
    ResultSet rs = null;

    try {
        jb.connect();
        rs = jb.vedeTabela("filme");
    } catch (Exception e) {
        out.println("<p style='color:red;'>Eroare la conectare: " + e.getMessage() + "</p>");
    }
%>

<table>
    <tr>
        <th>ID</th>
        <th>Nume Film</th>
        <th>Gen</th>
        <th>An</th>
        <th>Producător</th>
        <th>Limba</th>
        <th>Rating IMDb</th>
    </tr>

<%
    if (rs != null) {
        while (rs.next()) {
%>

    <tr>
        <td><%= rs.getInt("idfilme") %></td>
        <td><%= rs.getString("numeFilm") %></td>
        <td><%= rs.getString("genFilm") %></td>
        <td><%= rs.getInt("anFilm") %></td>
        <td><%= rs.getString("producatorFilm") %></td>
        <td><%= rs.getString("limbaFilm") %></td>
        <td><%= rs.getInt("ratingIMBD") %></td>
    </tr>

<%
        }
    }
%>

</table>

</div>

<a class="back-btn" href="index.html">⬅ Înapoi la meniu</a>

</body>
</html>
