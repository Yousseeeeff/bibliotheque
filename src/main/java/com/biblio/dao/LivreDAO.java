package com.biblio.dao;

import com.biblio.model.Livre;
import com.biblio.utils.DBConnection;
import java.sql.*;
import java.util.*;

public class LivreDAO {

    public List<Livre> getTous() {
        List<Livre> liste = new ArrayList<>();
        String sql = "SELECT * FROM livres ORDER BY titre";
        try {
            ResultSet rs = DBConnection.getInstance().prepareStatement(sql).executeQuery();
            while (rs.next()) liste.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public Livre getById(int id) {
        String sql = "SELECT * FROM livres WHERE id = ?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean ajouter(Livre l) {
        String sql = "INSERT INTO livres (titre, auteur, genre, quantite) VALUES (?,?,?,?)";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setString(1, l.getTitre()); stmt.setString(2, l.getAuteur());
            stmt.setString(3, l.getGenre()); stmt.setInt(4, l.getQuantite());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean modifier(Livre l) {
        String sql = "UPDATE livres SET titre=?, auteur=?, genre=?, quantite=? WHERE id=?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setString(1, l.getTitre()); stmt.setString(2, l.getAuteur());
            stmt.setString(3, l.getGenre()); stmt.setInt(4, l.getQuantite());
            stmt.setInt(5, l.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean supprimer(int id) {
        String sql = "DELETE FROM livres WHERE id = ?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Livre map(ResultSet rs) throws SQLException {
        return new Livre(rs.getInt("id"), rs.getString("titre"),
            rs.getString("auteur"), rs.getString("genre"), rs.getInt("quantite"));
    }
}
