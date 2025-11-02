package com.example.retailanalyticsmanager.web;


import com.example.retailanalyticsmanager.dao.*;
import com.example.retailanalyticsmanager.model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
@WebServlet("/ventes")
public class    VenteServlet extends HttpServlet {

    private VenteDao venteDao = new VenteDao();
    private ProduitDao produitDao = new ProduitDao();
    private ClientDao clientDao = new ClientDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setAttribute("ventes", venteDao.findAll());
        req.setAttribute("produits", produitDao.findAll());
        req.setAttribute("clients", clientDao.findAll());

        // Statistiques
        req.setAttribute("ca", venteDao.getChiffreAffairesTotal());
        req.setAttribute("topProduits", venteDao.getTopProduits());
        req.setAttribute("panierMoyen", venteDao.getPanierMoyenParClient());
        req.setAttribute("categories", venteDao.getVentesParCategorie());

        req.getRequestDispatcher("/pages/ventes.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Long produitId = Long.parseLong(req.getParameter("produitId"));
        Long clientId = Long.parseLong(req.getParameter("clientId"));
        int quantite = Integer.parseInt(req.getParameter("quantite"));

        Produit produit = produitDao.findById(produitId);
        Client client = clientDao.findById(clientId);

        if (produit != null && client != null) {
            double prixTotal = quantite * produit.getPrixUnitaire();
            Vente v = new Vente(LocalDateTime.now(), quantite, prixTotal,
                    produit, client);
            venteDao.save(v);

            // Mettre à jour le stock
            produitDao.updateStock(produitId, quantite);
        }

        resp.sendRedirect("ventes");
    }
}