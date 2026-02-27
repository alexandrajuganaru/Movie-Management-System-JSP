<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="db.JavaBean, java.sql.*" %>

<!DOCTYPE html>
<html lang="ro">
<head>
<meta charset="UTF-8">
<title>Modifică Locație</title>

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

<h1>✏ Modifică Locație</h1>

<%
    JavaBean jb = new JavaBean();
    jb.connect();

    ResultSet rsLoc = jb.vedeTabela("locatii");
%>

<!-- Selectezi locația -->
<div class="select-container">
    <form method="post">
        <label><b>Selectează locația:</b></label>
        <select name="idLocatie" required>
            <option value="">-- Alege o locație --</option>

            <%
                while (rsLoc.next()) {
            %>
                <option value="<%= rsLoc.getInt("idlocatii") %>">
                    <%= rsLoc.getString("taraLocatie") %> - 
                    <%= rsLoc.getString("orasLocatie") %> (ID <%= rsLoc.getInt("idlocatii") %>)
                </option>
            <%
                }
            %>
        </select>

        <button type="submit" name="select">Selectează</button>
    </form>
</div>

<%
    // Dacă a fost selectată o locație
    if (request.getParameter("select") != null) {

        int idSel = Integer.parseInt(request.getParameter("idLocatie"));
        ResultSet loc = jb.intoarceLinie("locatii", "idlocatii", idSel);

        if (loc.next()) {
%>

<!-- Formular modificare locație -->
<form method="post">

    <input type="hidden" name="idLocatie" value="<%= loc.getInt("idlocatii") %>">

    <input type="text" name="tara" value="<%= loc.getString("taraLocatie") %>" placeholder="Țară" required>
    <input type="text" name="oras" value="<%= loc.getString("orasLocatie") %>" placeholder="Oraș" required>
    <input type="text" name="adresa" value="<%= loc.getString("adresaLocatie") %>" placeholder="Adresă completă" required>

    <button type="submit" name="update">Modifică Locația</button>

</form>

<%
        }
    }

    // UPDATE locație
    if (request.getParameter("update") != null) {

        try {
            int id = Integer.parseInt(request.getParameter("idLocatie"));

            String[] campuri = {"taraLocatie", "orasLocatie", "adresaLocatie"};
            String[] valori = {
                request.getParameter("tara"),
                request.getParameter("oras"),
                request.getParameter("adresa")
            };

            jb.modificaTabela("locatii", "idlocatii", id, campuri, valori);

            out.println("<p class='success'>✔ Locație modificată cu succes!</p>");

        } catch (Exception e) {
            out.println("<p class='error'>Eroare: " + e.getMessage() + "</p>");
        }
    }

%>

<a class="back-btn" href="index.html">⬅ Înapoi la meniu</a>

</body>
</html>
