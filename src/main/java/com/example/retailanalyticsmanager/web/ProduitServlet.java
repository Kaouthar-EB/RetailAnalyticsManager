package com.example.retailanalyticsmanager.web;


import com.example.retailanalyticsmanager.dao.ProduitDao;
import com.example.retailanalyticsmanager.model.Produit;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/produits")
public class ProduitServlet extends HttpServlet {

    private ProduitDao dao = new ProduitDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("produits", dao.findAll());
        req.getRequestDispatcher("/pages/produits.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String categorie = req.getParameter("categorie");
        double prix = Double.parseDouble(req.getParameter("prix"));
        int stock = Integer.parseInt(req.getParameter("stock"));

            dao.save(new Produit(nom, categorie, prix, stock));
        resp.sendRedirect("produits");
    }
}