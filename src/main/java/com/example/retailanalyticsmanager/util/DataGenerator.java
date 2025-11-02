package com.example.retailanalyticsmanager.util;


import com.example.retailanalyticsmanager.dao.JpaUtil;
import com.example.retailanalyticsmanager.model.Client;
import com.example.retailanalyticsmanager.model.Produit;
import com.example.retailanalyticsmanager.model.Vente;
import jakarta.persistence.EntityManager;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

public class DataGenerator {

    private static final String[] PRENOMS = {
            "Mohamed", "Fatima", "Ahmed", "Amina", "Hassan", "Khadija",
            "Youssef", "Laila", "Omar", "Nadia"
    };

    private static final String[] NOMS = {
            "Alami", "Benani", "Chraibi", "Dahbi", "El Fassi",
            "Fahmi", "Gharbi", "Hamidi", "Idrissi", "Jamal"
    };

    private static final String[] VILLES = {
            "Casablanca", "Rabat", "Fès", "Marrakech", "Tanger",
            "Agadir", "Meknès", "Oujda", "Kenitra", "Tétouan"
    };

    private static final String[][] PRODUITS = {
            {"Laptop Dell XPS", "Électronique", "12000"},
            {"iPhone 15 Pro", "Électronique", "15000"},
            {"Samsung Galaxy S24", "Électronique", "9000"},
            {"iPad Air", "Électronique", "6500"},
            {"AirPods Pro", "Électronique", "2500"},
            {"Chaise de Bureau", "Mobilier", "1500"},
            {"Bureau en Bois", "Mobilier", "4500"},
            {"Lampe LED", "Mobilier", "350"},
            {"T-Shirt Nike", "Vêtements", "250"},
            {"Jean Levi's", "Vêtements", "650"},
            {"Baskets Adidas", "Vêtements", "1200"},
            {"Sac à Dos", "Accessoires", "450"},
            {"Montre Casio", "Accessoires", "800"},
            {"Lunettes de Soleil", "Accessoires", "300"},
            {"Livre Java JEE", "Livres", "450"},
            {"Cahier A4", "Papeterie", "25"},
            {"Stylo Pilot", "Papeterie", "15"},
            {"Cafetière Nespresso", "Électroménager", "2800"},
            {"Micro-ondes LG", "Électroménager", "1900"},
            {"Aspirateur Dyson", "Électroménager", "4500"}
    };

    public static void main(String[] args) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();

        long t0 = System.currentTimeMillis();
        Random rnd = new Random();

        // 1. Créer des clients
        System.out.println("📊 Génération des clients...");
        List<Client> clients = new ArrayList<>();
        for (int i = 0; i < 50; i++) {
            String prenom = PRENOMS[rnd.nextInt(PRENOMS.length)];
            String nom = NOMS[rnd.nextInt(NOMS.length)];
            String email = prenom.toLowerCase() + "." + nom.toLowerCase() + "@email.ma";
            String ville = VILLES[rnd.nextInt(VILLES.length)];

            Client c = new Client(nom, prenom, email, ville);
            em.persist(c);
            clients.add(c);
        }
        System.out.println("✅ " + clients.size() + " clients créés");

        // 2. Créer des produits
        System.out.println("📦 Génération des produits...");
        List<Produit> produits = new ArrayList<>();
        for (String[] data : PRODUITS) {
            Produit p = new Produit(
                    data[0],
                    data[1],
                    Double.parseDouble(data[2]),
                    50 + rnd.nextInt(200)
            );
            em.persist(p);
            produits.add(p);
        }
        System.out.println("✅ " + produits.size() + " produits créés");

        // 3. Générer 10 000 ventes
        System.out.println("💰 Génération de 10 000 ventes...");
        for (int i = 0; i < 10000; i++) {
            Client client = clients.get(rnd.nextInt(clients.size()));
            Produit produit = produits.get(rnd.nextInt(produits.size()));

            int quantite = 1 + rnd.nextInt(5);
            double prixTotal = quantite * produit.getPrixUnitaire();

            LocalDateTime dateVente = LocalDateTime.now()
                    .minusDays(rnd.nextInt(365))
                    .minusHours(rnd.nextInt(24))
                    .minusMinutes(rnd.nextInt(60));

            Vente v = new Vente(dateVente, quantite, prixTotal, produit, client);
            em.persist(v);

            if (i % 50 == 0) {
                em.flush();
                em.clear();
            }

            if (i % 1000 == 0) {
                System.out.println("  → " + i + " ventes générées...");
            }
        }

        em.getTransaction().commit();
        em.close();

        long t1 = System.currentTimeMillis();
        System.out.println("\n✅ Génération terminée en " + (t1 - t0) + " ms");
        System.out.println("📈 Total: 50 clients, " + produits.size() +
                " produits, 10 000 ventes");
    }
}