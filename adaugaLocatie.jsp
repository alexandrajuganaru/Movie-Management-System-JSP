<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="db.JavaBean" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Adaugă Film</title>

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
    width: fit-content;
    margin-bottom: 30px;
}

form {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.08);
    width: 400px;
}

input {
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
    margin-top: 10px;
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
    transition: 0.25s;
}

.back-btn:hover {
    background: #0056b3;
    color: white;
}
</style>

</head>

<body>

<h1>➕ Adaugă un film</h1>

<%
    if (request.getParameter("submit") != null) {
        try {
            String nume = request.getParameter("numeFilm");
            String gen = request.getParameter("genFilm");
            int an = Integer.parseInt(request.getParameter("anFilm"));
            String producator = request.getParameter("producatorFilm");
            String limba = request.getParameter("limbaFilm");
            int rating = Integer.parseInt(request.getParameter("ratingIMBD"));

            JavaBean jb = new JavaBean();
            jb.connect();
            jb.adaugaFilm(nume, gen, an, producator, limba, rating);

            out.println("<p class='success'>✔ Film adăugat cu succes!</p>");

        } catch (Exception e) {
            out.println("<p class='error'>Eroare: " + e.getMessage() + "</p>");
        }
    }
%>

<form method="post">

    <input type="text" name="numeFilm" placeholder="Nume film" required>
    <input type="text" name="genFilm" placeholder="Gen" required>
    <input type="number" name="anFilm" placeholder="An" required>
    <input type="text" name="producatorFilm" placeholder="Producător" required>
    <input type="text" name="limbaFilm" placeholder="Limba" required>
    <input type="number" name="ratingIMBD" placeholder="Rating IMDb" required>

    <button type="submit" name="submit">Adaugă Film</button>
</form>

<a class="back-btn" href="index.html">⬅ Înapoi la meniu</a>

</body>
</html>
