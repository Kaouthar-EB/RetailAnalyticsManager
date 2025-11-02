package com.example.retailanalyticsmanager.dao;

import com.example.retailanalyticsmanager.model.Client;
import jakarta.persistence.EntityManager;
import java.util.List;

public class ClientDao {

    public void save(Client c) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(c);
        em.getTransaction().commit();
        em.close();
    }

    public List<Client> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Client> list = em.createQuery("SELECT c FROM Client c", Client.class)
                .getResultList();
        em.close();
        return list;
    }

    public Client findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        Client c = em.find(Client.class, id);
        em.close();
        return c;
    }
}