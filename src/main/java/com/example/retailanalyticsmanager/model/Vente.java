package com.example.retailanalyticsmanager.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
public class Vente {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private LocalDateTime dateVente;
    private int quantite;
    private double prixTotal;

    @ManyToOne
    @JoinColumn(name = "produit_id")
    private Produit produit;

    @ManyToOne
    @JoinColumn(name = "client_id")
    private Client client;

    public Vente() {}

    public Vente(LocalDateTime dateVente, int quantite, double prixTotal,
                 Produit produit, Client client) {
        this.dateVente = dateVente;
        this.quantite = quantite;
        this.prixTotal = prixTotal;
        this.produit = produit;
        this.client = client;
    }

    // Getters et Setters
    public Long getId() { return id; }

    public LocalDateTime getDateVente() { return dateVente; }
    public void setDateVente(LocalDateTime dateVente) { this.dateVente = dateVente; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public double getPrixTotal() { return prixTotal; }
    public void setPrixTotal(double prixTotal) { this.prixTotal = prixTotal; }

    public Produit getProduit() { return produit; }
    public void setProduit(Produit produit) { this.produit = produit; }

    public Client getClient() { return client; }
    public void setClient(Client client) { this.client = client; }
}