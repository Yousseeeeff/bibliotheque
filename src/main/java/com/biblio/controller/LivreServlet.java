package com.biblio.controller;

import com.biblio.dao.LivreDAO;
import com.biblio.model.Livre;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/livres")
public class LivreServlet extends HttpServlet {

    private final LivreDAO dao = new LivreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("livres", dao.getTous());
        req.getRequestDispatcher("/WEB-INF/views/livres.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        String action = req.getParameter("action");

        switch (action != null ? action : "") {
            case "ajouter"   -> handleAjouter(req, resp);
            case "modifier"  -> handleModifier(req, resp);
            case "supprimer" -> handleSupprimer(req, resp);
            default          -> resp.sendRedirect(req.getContextPath() + "/livres");
        }
    }

    private void handleAjouter(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        Livre l = new Livre();
        l.setTitre(req.getParameter("titre").trim());
        l.setAuteur(req.getParameter("auteur").trim());
        l.setGenre(req.getParameter("genre").trim());
        l.setQuantite(Integer.parseInt(req.getParameter("quantite")));

        if (dao.ajouter(l)) {
            resp.sendRedirect(req.getContextPath() + "/livres?success=ajout");
        } else {
            req.setAttribute("erreur", "Erreur lors de l'ajout.");
            doGet(req, resp);
        }
    }

    private void handleModifier(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {
        Livre l = new Livre();
        l.setId(Integer.parseInt(req.getParameter("id")));
        l.setTitre(req.getParameter("titre").trim());
        l.setAuteur(req.getParameter("auteur").trim());
        l.setGenre(req.getParameter("genre").trim());
        l.setQuantite(Integer.parseInt(req.getParameter("quantite")));

        if (dao.modifier(l)) {
            resp.sendRedirect(req.getContextPath() + "/livres?success=modif");
        } else {
            req.setAttribute("erreur", "Erreur lors de la modification.");
            doGet(req, resp);
        }
    }

    private void handleSupprimer(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        dao.supprimer(Integer.parseInt(req.getParameter("id")));
        resp.sendRedirect(req.getContextPath() + "/livres?success=suppression");
    }
}
