<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="db.JavaBean, java.sql.*" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Modifică Film</title>

<style>

body {
    font-family: "Roboto", sans-serif;
    background: #f6f6f6;
    display: flex;
    flex-direction: column;
    align-items: center;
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
    margin-bottom: 30px;
}

form, .select-container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.08);
    width: 420px;
    margin-bottom: 25px;
}

input, select {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 2px solid #0056b3;
    border-radius: 8px;
    font-size: 15px;
}

button {
    width: 100%;
    padding: 12px;
    background: #0056b3;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #003d80;
}

.success {
    color: green;
    font-weight: bold;
}

.error {
    color: red;
    font-weight: bold;
}

.back-btn {
    margin-top: 20px;
    padding: 12px 20px;
    background: white;
    border: 2px solid #0056b3;
    border-radius: 8px;
    color: #0056b3;
    font-weight: bold;
    text-decoration: none;
}

.back-btn:hover {
    background: #0056b3;
    color: white;
}

</style>
</head>

<body>

<h1>✏ Modifică Film</h1>

<%
    JavaBean jb = new JavaBean();
    jb.connect();

    ResultSet rs = jb.vedeTabela("filme");
%>


<div class="select-container">
    <form method="post">
        <label><b>Selectează filmul:</b></label>
        <select name="idFilm" required>
            <option value="">-- Alege un film --</option>

            <%
                while (rs.next()) {
            %>
                <option value="<%= rs.getInt("idfilme") %>">
                    <%= rs.getString("numeFilm") %> (ID <%= rs.getInt("idfilme") %>)
                </option>
            <%
                }
            %>
        </select>

        <button type="submit" name="select">Selectează</button>
    </form>
</div>

<%
    // Dacă s-a apăsat select
    if (request.getParameter("select") != null) {

        int idSelectat = Integer.parseInt(request.getParameter("idFilm"));
        ResultSet film = jb.intoarceLinie("filme", "idfilme", idSelectat);

        if (film.next()) {
%>


<form method="post">
    <input type="hidden" name="idFilm" value="<%= film.getInt("idfilme") %>">

    <input type="text" name="nume" value="<%= film.getString("numeFilm") %>" placeholder="Nume film" required>
    <input type="text" name="gen" value="<%= film.getString("genFilm") %>" placeholder="Gen" required>
    <input type="number" name="an" value="<%= film.getInt("anFilm") %>" placeholder="An" required>
    <input type="text" name="producator" value="<%= film.getString("producatorFilm") %>" placeholder="Producător" required>
    <input type="text" name="limba" value="<%= film.getString("limbaFilm") %>" placeholder="Limba" required>
    <input type="number" name="rating" value="<%= film.getInt("ratingIMBD") %>" placeholder="Rating IMDb" required>

    <button type="submit" name="update">Modifică Filmul</button>
</form>

<%
        }
    }

  
    if (request.getParameter("update") != null) {

        try {
            int id = Integer.parseInt(request.getParameter("idFilm"));

            String[] campuri = {"numeFilm", "genFilm", "anFilm", "producatorFilm", "limbaFilm", "ratingIMBD"};
            String[] valori = {
                request.getParameter("nume"),
                request.getParameter("gen"),
                request.getParameter("an"),
                request.getParameter("producator"),
                request.getParameter("limba"),
                request.getParameter("rating")
            };

            jb.modificaTabela("filme", "idfilme", id, campuri, valori);

            out.println("<p class='success'>✔ Film modificat cu succes!</p>");

        } catch (Exception e) {
            out.println("<p class='error'>Eroare: " + e.getMessage() + "</p>");
        }
    }
%>

<a class="back-btn" href="index.html">⬅ Înapoi la meniu</a>

</body>
</html>
