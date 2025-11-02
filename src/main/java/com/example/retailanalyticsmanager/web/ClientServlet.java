package com.example.retailanalyticsmanager.web;


import com.example.retailanalyticsmanager.dao.ClientDao;
import com.example.retailanalyticsmanager.model.Client;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/clients")
public class ClientServlet extends HttpServlet {

    private ClientDao dao = new ClientDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("clients", dao.findAll());
        req.getRequestDispatcher("/pages/clients.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        String email = req.getParameter("email");
        String ville = req.getParameter("ville");

        dao.save(new Client(nom, prenom, email, ville));
        resp.sendRedirect("clients");
    }
}
