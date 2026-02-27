<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="db.JavaBean, java.sql.*" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Modifică Protagonist</title>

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

<h1>✏ Modifică Protagonist</h1>

<%
    JavaBean jb = new JavaBean();
    jb.connect();

    ResultSet rsProt = jb.vedeTabela("protagonist");
%>

<!-- Selectezi protagonistul -->
<div class="select-container">
    <form method="post">
        <label><b>Selectează protagonistul:</b></label>
        <select name="idProtagonist" required>
            <option value="">-- Alege --</option>

            <%
                while (rsProt.next()) {
            %>
                <option value="<%= rsProt.getInt("idprotagonist") %>">
                    <%= rsProt.getString("numeProtagonist") %> <%= rsProt.getString("prenumeProtagonist") %> (ID <%= rsProt.getInt("idprotagonist") %>)
                </option>
            <%
                }
            %>
        </select>

        <button type="submit" name="select">Selectează</button>
    </form>
</div>

<%
    // Dacă s-a ales un protagonist
    if (request.getParameter("select") != null) {

        int idSel = Integer.parseInt(request.getParameter("idProtagonist"));
        ResultSet p = jb.intoarceLinie("protagonist", "idprotagonist", idSel);

        if (p.next()) {

            // Avem nevoie și de liste pentru filme și locații
            ResultSet rsFilme = jb.vedeTabela("filme");
            ResultSet rsLoc = jb.vedeTabela("locatii");
%>

<form method="post">

    <input type="hidden" name="idProtagonist" value="<%= p.getInt("idprotagonist") %>">

    <input type="text" name="nume" value="<%= p.getString("numeProtagonist") %>" placeholder="Nume" required>
    <input type="text" name="prenume" value="<%= p.getString("prenumeProtagonist") %>" placeholder="Prenume" required>
    <input type="number" name="varsta" value="<%= p.getInt("varstaProtagonist") %>" placeholder="Vârstă" required>

    <label><b>Film:</b></label>
    <select name="idFilm" required>
        <%
            while (rsFilme.next()) {
        %>
            <option value="<%= rsFilme.getInt("idfilme") %>" 
                <%= (rsFilme.getInt("idfilme") == p.getInt("idfilme")) ? "selected" : "" %> >
                <%= rsFilme.getString("numeFilm") %>
            </option>
        <% } %>
    </select>

    <label><b>Locație:</b></label>
    <select name="idLocatie" required>
        <%
            while (rsLoc.next()) {
        %>
            <option value="<%= rsLoc.getInt("idlocatii") %>"
                <%= (rsLoc.getInt("idlocatii") == p.getInt("idlocatii")) ? "selected" : "" %> >
                <%= rsLoc.getString("taraLocatie") %> - <%= rsLoc.getString("orasLocatie") %>
            </option>
        <% } %>
    </select>

    <button type="submit" name="update">Modifică Protagonist</button>
</form>

<%
        }
    }

    // UPDATE
    if (request.getParameter("update") != null) {

        try {
            int id = Integer.parseInt(request.getParameter("idProtagonist"));

            String[] campuri = {"numeProtagonist", "prenumeProtagonist", "varstaProtagonist", "idfilme", "idlocatii"};
            String[] valori = {
                request.getParameter("nume"),
                request.getParameter("prenume"),
                request.getParameter("varsta"),
                request.getParameter("idFilm"),
                request.getParameter("idLocatie")
            };

            jb.modificaTabela("protagonist", "idprotagonist", id, campuri, valori);

            out.println("<p class='success'>✔ Protagonist modificat cu succes!</p>");

        } catch (Exception e) {
            out.println("<p class='error'>Eroare: " + e.getMessage() + "</p>");
        }
    }
%>

<a class="back-btn" href="index.html">⬅ Înapoi la meniu</a>

</body>
</html>
