<!DOCTYPE html> 
<html lang="ro">
<head>
    <meta charset="UTF-8">
    <title>Aplicație Filme</title>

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


.container {
    width: 450px;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.08);
    margin-bottom: 25px;
}


.section-title {
    font-size: 22px;
    font-weight: 700;
    color: #0056b3; 
    border-bottom: 2px solid #0056b3;
    padding-bottom: 5px;
    margin: 0 auto 20px auto;
    width: fit-content;
    display: block; 
    text-align: center;
}


button {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    font-size: 15px;
    border: 2px solid #0056b3;
    border-radius: 8px;
    background: white;
    cursor: pointer;
    transition: 0.25s;
}

button:hover {
    background: #0056b3;
    color: white;
}

/* Footer */
footer {
    margin-top: 30px;
    font-size: 14px;
    color: #777;
}
</style>
    
</head>

<body>

    <h1>📽 Aplicație Administrare Filme</h1>

    <div class="container">
        <div class="section-title">Vizualizări</div>
        <button onclick="location.href='vizualizareFilme.jsp'">🎬 Filme</button>
        <button onclick="location.href='vizualizareProtagonisti.jsp'">👤 Protagoniști</button>
        <button onclick="location.href='vizualizareLocatii.jsp'">📍 Locații</button>
    </div>

    <div class="container">
        <div class="section-title">Adăugări</div>

        <button onclick="location.href='adaugaFilm.jsp'">➕ Adaugă film</button>
        <button onclick="location.href='adaugaProtagonist.jsp'">➕ Adaugă protagonist</button>
        <button onclick="location.href='adaugaLocatie.jsp'">➕ Adaugă locație</button>
    </div>

    <div class="container">
        <div class="section-title">Modificări</div>
        <button onclick="location.href='modificaFilm.jsp'">✏ Modifică film</button>
        <button onclick="location.href='modificaProtagonist.jsp'">✏ Modifică protagonist</button>
        <button onclick="location.href='modificaLocatie.jsp'">✏ Modifică locație</button>
    </div>

    <div class="container">
        <div class="section-title">Ștergeri</div>
        <button onclick="location.href='stergeFilm.jsp'">🗑 Șterge film</button>
        <button onclick="location.href='stergeProtagonist.jsp'">🗑 Șterge protagonist</button>
        <button onclick="location.href='stergeLocatie.jsp'">🗑 Șterge locație</button>
    </div>

    

</body>
</html>
