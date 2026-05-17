package com.biblio.dao;

import com.biblio.model.Emprunt;
import com.biblio.utils.DBConnection;
import java.sql.*;
import java.sql.Date;
import java.util.*;

public class EmpruntDAO {

    public List<Emprunt> getTous() {
        List<Emprunt> liste = new ArrayList<>();
        String sql = """
            SELECT e.*, l.titre AS titre_livre
            FROM emprunts e
            JOIN livres l ON e.id_livre = l.id
            ORDER BY e.date_emprunt DESC
            """;
        try {
            ResultSet rs = DBConnection.getInstance().prepareStatement(sql).executeQuery();
            while (rs.next()) liste.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public boolean ajouter(Emprunt e) {
        String sql = "INSERT INTO emprunts (id_livre, emprunteur_nom, emprunteur_email, date_emprunt, date_retour, statut) VALUES (?,?,?,?,?,'En cours')";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setInt(1, e.getIdLivre());
            stmt.setString(2, e.getEmprunteurNom());
            stmt.setString(3, e.getEmprunteurEmail());
            stmt.setDate(4, Date.valueOf(e.getDateEmprunt()));
            stmt.setDate(5, Date.valueOf(e.getDateRetour()));
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); return false; }
    }

    public boolean modifier(Emprunt e) {
        String sql = "UPDATE emprunts SET id_livre=?, emprunteur_nom=?, emprunteur_email=?, date_emprunt=?, date_retour=?, statut=? WHERE id=?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setInt(1, e.getIdLivre());
            stmt.setString(2, e.getEmprunteurNom());
            stmt.setString(3, e.getEmprunteurEmail());
            stmt.setDate(4, Date.valueOf(e.getDateEmprunt()));
            stmt.setDate(5, Date.valueOf(e.getDateRetour()));
            stmt.setString(6, e.getStatut());
            stmt.setInt(7, e.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException ex) { ex.printStackTrace(); return false; }
    }

    public boolean supprimer(int id) {
        String sql = "DELETE FROM emprunts WHERE id = ?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Emprunt map(ResultSet rs) throws SQLException {
        Emprunt e = new Emprunt(
            rs.getInt("id"), rs.getInt("id_livre"),
            rs.getString("emprunteur_nom"), rs.getString("emprunteur_email"),
            rs.getDate("date_emprunt").toLocalDate(),
            rs.getDate("date_retour").toLocalDate(),
            rs.getString("statut")
        );
        e.setTitreLivre(rs.getString("titre_livre"));
        // Mise à jour automatique du statut si en retard (java.time)
        if (e.isEnRetard()) e.setStatut("En retard");
        return e;
    }
}
