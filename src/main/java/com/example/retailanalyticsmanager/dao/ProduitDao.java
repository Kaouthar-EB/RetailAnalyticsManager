package com.example.retailanalyticsmanager.dao;

import com.example.retailanalyticsmanager.model.Produit;
import jakarta.persistence.EntityManager;
import java.util.List;

public class ProduitDao {

    public void save(Produit p) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(p);
        em.getTransaction().commit();
        em.close();
    }

    public List<Produit> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Produit> list = em.createQuery("SELECT p FROM Produit p", Produit.class)
                .getResultList();
        em.close();
        return list;
    }

    public Produit findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        Produit p = em.find(Produit.class, id);
        em.close();
        return p;
    }

    public void updateStock(Long id, int nouvelleQuantite) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        Produit p = em.find(Produit.class, id);
        if (p != null) {
            p.setStock(p.getStock() - nouvelleQuantite);
        }
        em.getTransaction().commit();
        em.close();
    }
}