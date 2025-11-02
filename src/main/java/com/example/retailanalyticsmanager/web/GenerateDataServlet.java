package com.example.retailanalyticsmanager.web;

import com.example.retailanalyticsmanager.dao.JpaUtil;
import com.example.retailanalyticsmanager.model.*;
import jakarta.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.*;

@WebServlet("/generate")
public class GenerateDataServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int nbVentes = Integer.parseInt(req.getParameter("nbVentes"));

        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();

        Random rnd = new Random();

        // Récupérer les produits et clients existants
        List<Produit> produits = em.createQuery("SELECT p FROM Produit p", Produit.class)
                .getResultList();
        List<Client> clients = em.createQuery("SELECT c FROM Client c", Client.class)
                .getResultList();

        if (produits.isEmpty() || clients.isEmpty()) {
            em.getTransaction().rollback();
            em.close();
            resp.sendRedirect("ventes?error=nodata");
            return;
        }

        // Générer les ventes
        for (int i = 0; i < nbVentes; i++) {
            Client client = clients.get(rnd.nextInt(clients.size()));
            Produit produit = produits.get(rnd.nextInt(produits.size()));

            int quantite = 1 + rnd.nextInt(5);
            double prixTotal = quantite * produit.getPrixUnitaire();

            LocalDateTime dateVente = LocalDateTime.now()
                    .minusDays(rnd.nextInt(180))
                    .minusHours(rnd.nextInt(24));

            Vente v = new Vente(dateVente, quantite, prixTotal, produit, client);
            em.persist(v);

            if (i % 50 == 0) {
                em.flush();
                em.clear();
            }
        }

        em.getTransaction().commit();
        em.close();

        resp.sendRedirect("ventes");
    }
}