package com.biblio.model;

public class Livre {
    private int    id;
    private String titre;
    private String auteur;
    private String genre;
    private int    quantite;

    public Livre() {}
    public Livre(int id, String titre, String auteur, String genre, int quantite) {
        this.id = id; this.titre = titre; this.auteur = auteur;
        this.genre = genre; this.quantite = quantite;
    }

    public int    getId()       { return id; }
    public String getTitre()    { return titre; }
    public String getAuteur()   { return auteur; }
    public String getGenre()    { return genre; }
    public int    getQuantite() { return quantite; }

    public void setId(int id)             { this.id = id; }
    public void setTitre(String titre)    { this.titre = titre; }
    public void setAuteur(String auteur)  { this.auteur = auteur; }
    public void setGenre(String genre)    { this.genre = genre; }
    public void setQuantite(int q)        { this.quantite = q; }
}
