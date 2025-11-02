package com.example.retailanalyticsmanager.dao;

import com.example.retailanalyticsmanager.model.Vente;
import jakarta.persistence.EntityManager;
import java.util.List;

public class VenteDao {

    public void save(Vente v) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(v);
        em.getTransaction().commit();
        em.close();
    }

    public List<Vente> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Vente> list = em.createQuery(
                        "SELECT v FROM Vente v JOIN FETCH v.produit JOIN FETCH v.client",
                        Vente.class)
                .getResultList();
        em.close();
        return list;
    }

    // Chiffre d'affaires total
    public Double getChiffreAffairesTotal() {
        EntityManager em = JpaUtil.getEntityManager();
        Double ca = em.createQuery(
                        "SELECT SUM(v.prixTotal) FROM Vente v", Double.class)
                .getSingleResult();
        em.close();
        return ca != null ? ca : 0.0;
    }

    // Produits les plus vendus
    public List<Object[]> getTopProduits() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Object[]> results = em.createQuery(
                        "SELECT v.produit.nom, SUM(v.quantite), SUM(v.prixTotal) " +
                                "FROM Vente v " +
                                "GROUP BY v.produit.nom " +
                                "ORDER BY SUM(v.quantite) DESC",
                        Object[].class)
                .setMaxResults(10)
                .getResultList();
        em.close();
        return results;
    }

    // Panier moyen par client
    public List<Object[]> getPanierMoyenParClient() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Object[]> results = em.createQuery(
                        "SELECT CONCAT(v.client.nom, ' ', v.client.prenom), " +
                                "       COUNT(v), " +
                                "       AVG(v.prixTotal), " +
                                "       SUM(v.prixTotal) " +
                                "FROM Vente v " +
                                "GROUP BY v.client.id, v.client.nom, v.client.prenom " +
                                "ORDER BY SUM(v.prixTotal) DESC",
                        Object[].class)
                .getResultList();
        em.close();
        return results;
    }

    // Ventes par catégorie
    public List<Object[]> getVentesParCategorie() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Object[]> results = em.createQuery(
                        "SELECT v.produit.categorie, " +
                                "       COUNT(v), " +
                                "       SUM(v.quantite), " +
                                "       SUM(v.prixTotal) " +
                                "FROM Vente v " +
                                "GROUP BY v.produit.categorie " +
                                "ORDER BY SUM(v.prixTotal) DESC",
                        Object[].class)
                .getResultList();
        em.close();
        return results;
    }
}