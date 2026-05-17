package com.biblio.controller;

import com.biblio.dao.EmpruntDAO;
import com.biblio.dao.LivreDAO;
import com.biblio.model.Emprunt;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/emprunts")
public class EmpruntServlet extends HttpServlet {

    private final EmpruntDAO dao     = new EmpruntDAO();
    private final LivreDAO   livreDAO = new LivreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("emprunts", dao.getTous());
        req.setAttribute("livres",   livreDAO.getTous());
        req.getRequestDispatcher("/WEB-INF/views/emprunts.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        String action = req.getParameter("action");

        switch (action != null ? action : "") {
            case "ajouter"   -> handleAjouter(req, resp);
            case "modifier"  -> handleModifier(req, resp);
            case "supprimer" -> handleSupprimer(req, resp);
            default          -> resp.sendRedirect(req.getContextPath() + "/emprunts");
        }
    }

    private void handleAjouter(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        Emprunt e = new Emprunt();
        e.setIdLivre(Integer.parseInt(req.getParameter("idLivre")));
        e.setEmprunteurNom(req.getParameter("emprunteurNom").trim());
        e.setEmprunteurEmail(req.getParameter("emprunteurEmail").trim());
        // java.time.LocalDate pour les dates
        e.setDateEmprunt(LocalDate.parse(req.getParameter("dateEmprunt")));
        e.setDateRetour(LocalDate.parse(req.getParameter("dateRetour")));

        if (dao.ajouter(e)) {
            resp.sendRedirect(req.getContextPath() + "/emprunts?success=ajout");
        } else {
            req.setAttribute("erreur", "Erreur lors de l'ajout.");
            doGet(req, resp);
        }
    }

    private void handleModifier(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        Emprunt e = new Emprunt();
        e.setId(Integer.parseInt(req.getParameter("id")));
        e.setIdLivre(Integer.parseInt(req.getParameter("idLivre")));
        e.setEmprunteurNom(req.getParameter("emprunteurNom").trim());
        e.setEmprunteurEmail(req.getParameter("emprunteurEmail").trim());
        e.setDateEmprunt(LocalDate.parse(req.getParameter("dateEmprunt")));
        e.setDateRetour(LocalDate.parse(req.getParameter("dateRetour")));
        e.setStatut(req.getParameter("statut"));

        if (dao.modifier(e)) {
            resp.sendRedirect(req.getContextPath() + "/emprunts?success=modif");
        } else {
            req.setAttribute("erreur", "Erreur lors de la modification.");
            doGet(req, resp);
        }
    }

    private void handleSupprimer(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        dao.supprimer(Integer.parseInt(req.getParameter("id")));
        resp.sendRedirect(req.getContextPath() + "/emprunts?success=suppression");
    }
}
