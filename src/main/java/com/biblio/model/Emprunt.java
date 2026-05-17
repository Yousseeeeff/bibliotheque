package com.biblio.model;

import java.time.LocalDate;

public class Emprunt {
    private int       id;
    private int       idLivre;
    private String    titreLivre;   // joint depuis livres
    private String    emprunteurNom;
    private String    emprunteurEmail;
    private LocalDate dateEmprunt;
    private LocalDate dateRetour;
    private String    statut;       // "En cours" | "Retourné" | "En retard"

    public Emprunt() {}

    public Emprunt(int id, int idLivre, String emprunteurNom, String emprunteurEmail,
                   LocalDate dateEmprunt, LocalDate dateRetour, String statut) {
        this.id = id; this.idLivre = idLivre;
        this.emprunteurNom = emprunteurNom; this.emprunteurEmail = emprunteurEmail;
        this.dateEmprunt = dateEmprunt; this.dateRetour = dateRetour;
        this.statut = statut;
    }

    public int       getId()              { return id; }
    public int       getIdLivre()         { return idLivre; }
    public String    getTitreLivre()      { return titreLivre; }
    public String    getEmprunteurNom()   { return emprunteurNom; }
    public String    getEmprunteurEmail() { return emprunteurEmail; }
    public LocalDate getDateEmprunt()     { return dateEmprunt; }
    public LocalDate getDateRetour()      { return dateRetour; }
    public String    getStatut()          { return statut; }

    public void setId(int id)                      { this.id = id; }
    public void setIdLivre(int idLivre)            { this.idLivre = idLivre; }
    public void setTitreLivre(String t)            { this.titreLivre = t; }
    public void setEmprunteurNom(String n)         { this.emprunteurNom = n; }
    public void setEmprunteurEmail(String e)       { this.emprunteurEmail = e; }
    public void setDateEmprunt(LocalDate d)        { this.dateEmprunt = d; }
    public void setDateRetour(LocalDate d)         { this.dateRetour = d; }
    public void setStatut(String s)                { this.statut = s; }

    /**
     * Calcule automatiquement si l'emprunt est en retard (java.time).
     */
    public boolean isEnRetard() {
        return "En cours".equals(statut)
            && dateRetour != null
            && LocalDate.now().isAfter(dateRetour);
    }
}
