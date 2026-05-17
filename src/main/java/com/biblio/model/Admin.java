package com.biblio.model;

public class Admin {
    private int    id;
    private String email;
    private String motDePasse;

    public Admin() {}
    public Admin(int id, String email, String motDePasse) {
        this.id = id; this.email = email; this.motDePasse = motDePasse;
    }

    public int    getId()          { return id; }
    public String getEmail()       { return email; }
    public String getMotDePasse()  { return motDePasse; }

    public void setId(int id)                  { this.id = id; }
    public void setEmail(String email)         { this.email = email; }
    public void setMotDePasse(String mdp)      { this.motDePasse = mdp; }
}
