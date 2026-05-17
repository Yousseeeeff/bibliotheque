package com.biblio.dao;

import com.biblio.model.Admin;
import com.biblio.utils.DBConnection;
import com.biblio.utils.PasswordUtils;
import java.sql.*;

public class AdminDAO {

    public Admin authentifier(String email, String mdpClair) {
        String sql = "SELECT id, email, mot_de_passe FROM admin WHERE email = ?";
        try {
            PreparedStatement stmt = DBConnection.getInstance().prepareStatement(sql);
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                String hash = rs.getString("mot_de_passe");
                if (PasswordUtils.verifier(mdpClair, hash)) {
                    return new Admin(rs.getInt("id"), rs.getString("email"), hash);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
}
