package com.biblio.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // ⚠️ Remplace par tes infos Supabase
    private static final String URL      = "jdbc:postgresql://aws-0-eu-west-1.pooler.supabase.com:5432/postgres?user=postgres.lwiwwzozugaleyvggrto&password=tbWBh4PP5JRiXilo";
    

    private static Connection instance = null;

    private DBConnection() {}

    public static Connection getInstance() throws SQLException {
        if (instance == null || instance.isClosed()) {
            try {
                Class.forName("org.postgresql.Driver");
                instance = DriverManager.getConnection(URL);
            } catch (ClassNotFoundException e) {
                throw new SQLException("Driver PostgreSQL introuvable", e);
            }
        }
        return instance;
    }
}
