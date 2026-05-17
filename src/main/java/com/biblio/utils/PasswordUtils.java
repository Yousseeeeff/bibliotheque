package com.biblio.utils;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;

/**
 * Hachage des mots de passe via java.security.MessageDigest (SHA-256).
 * API Java interne — aucune dépendance externe.
 */
public class PasswordUtils {

    private static final String SALT = "BiblioApp2025@ISITD";

    public static String hacher(String motDePasse) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            String salted = SALT + motDePasse;
            byte[] hash = digest.digest(salted.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 non disponible", e);
        }
    }

    public static boolean verifier(String clair, String hash) {
        return hacher(clair).equals(hash);
    }
}
