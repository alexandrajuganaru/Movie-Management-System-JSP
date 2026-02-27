package db;

import java.sql.*;

public class JavaBean {

    private String error;
    private Connection con;

  

    public JavaBean() {}

   

    public void connect() throws Exception {
        connect("pibd_proiect"); 
    }

    public void connect(String bd) throws Exception {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/" + bd + "?useSSL=false&allowPublicKeyRetrieval=true",
                    "root", "Albastru05!"       
            );
        } catch (ClassNotFoundException e) {
            throw new Exception("Driver MySQL lipsa!");
        } catch (SQLException e) {
            throw new Exception("Nu s-a putut realiza conexiunea la DB!");
        }
    }

    public void disconnect() throws SQLException {
        if (con != null) con.close();
    }




    public void adaugaFilm(String numeFilm, String genFilm, int anFilm, String producatorFilm,
                           String limbaFilm, int ratingIMBD) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "INSERT INTO filme(numeFilm, genFilm, anFilm, producatorFilm, limbaFilm, ratingIMBD) VALUES(?,?,?,?,?,?)";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, numeFilm);
            stmt.setString(2, genFilm);
            stmt.setInt(3, anFilm);
            stmt.setString(4, producatorFilm);
            stmt.setString(5, limbaFilm);
            stmt.setInt(6, ratingIMBD);
            stmt.executeUpdate();
        }
    }

    public void adaugaProtagonist(String nume, String prenume, int varsta, int idFilm, int idLocatie) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "INSERT INTO protagonist(numeProtagonist, prenumeProtagonist, varstaProtagonist, idfilme, idlocatii) VALUES(?,?,?,?,?)";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, nume);
            stmt.setString(2, prenume);
            stmt.setInt(3, varsta);
            stmt.setInt(4, idFilm);
            stmt.setInt(5, idLocatie);
            stmt.executeUpdate();
        }
    }

    public void adaugaLocatie(String tara, String oras, String adresa) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "INSERT INTO locatii(taraLocatie, orasLocatie, adresaLocatie) VALUES(?,?,?)";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, tara);
            stmt.setString(2, oras);
            stmt.setString(3, adresa);
            stmt.executeUpdate();
        }
    }


   

    public ResultSet vedeTabela(String tabel) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        try {
            Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            return stmt.executeQuery("SELECT * FROM " + tabel);
        } catch (SQLException e) {
            throw new Exception("Eroare SELECT tabel: " + tabel);
        }
    }


    public ResultSet vedeFilmeComplet() throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "SELECT f.numeFilm, f.genFilm, f.ratingIMBD, " +
                     "p.numeProtagonist, p.prenumeProtagonist, p.varstaProtagonist, " +
                     "l.taraLocatie, l.orasLocatie, l.adresaLocatie " +
                     "FROM filme f " +
                     "LEFT JOIN protagonist p ON p.idfilme = f.idfilme " +
                     "LEFT JOIN locatii l ON l.idlocatii = p.idlocatii";

        try {
            Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
            return stmt.executeQuery(sql);
        } catch (SQLException e) {
            throw new Exception("Eroare SELECT complex!");
        }
    }




    public void stergeDateTabela(String[] ids, String tabela, String coloana) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "DELETE FROM " + tabela + " WHERE " + coloana + " = ?";
        PreparedStatement stmt = con.prepareStatement(sql);

        for (String id : ids) {
            stmt.setInt(1, Integer.parseInt(id));
            stmt.execute();
        }
    }


  

    public void modificaTabela(String tabela, String id, int valoareID, String[] campuri, String[] valori) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        StringBuilder update = new StringBuilder("UPDATE " + tabela + " SET ");

        for (int i = 0; i < campuri.length; i++) {
            update.append(campuri[i]).append(" = '").append(valori[i]).append("'");
            if (i < campuri.length - 1) update.append(", ");
        }

        update.append(" WHERE ").append(id).append(" = ").append(valoareID);

        try (Statement stmt = con.createStatement()) {
            stmt.executeUpdate(update.toString());
        }
    }




    public ResultSet intoarceLinie(String tabela, String coloanaID, int ID) throws Exception {

        if (con == null) throw new Exception("Conexiune inexistentă!");

        String sql = "SELECT * FROM " + tabela + " WHERE " + coloanaID + "=" + ID;

        Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
        return stmt.executeQuery(sql);
    }
}
