<%--
  Created by IntelliJ IDEA.
  User: kaout
  Date: 11/1/2025
  Time: 11:27 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Produits</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        h1 {
            color: #667eea;
            margin-bottom: 30px;
            text-align: center;
        }
        .form-section {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 15px;
        }
        .form-group {
            display: flex;
            flex-direction: column;
        }
        label {
            font-weight: 600;
            color: #555;
            margin-bottom: 5px;
        }
        input, select {
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        button {
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            font-size: 1em;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s;
        }
        button:hover {
            transform: scale(1.05);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        thead {
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            color: white;
        }
        th, td {
            padding: 15px;
            text-align: left;
        }
        th {
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9em;
        }
        tbody tr {
            border-bottom: 1px solid #eee;
            transition: background 0.3s;
        }
        tbody tr:hover {
            background: #f8f9fa;
        }
        .badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 600;
        }
        .badge-electronics { background: #e3f2fd; color: #1976d2; }
        .badge-furniture { background: #fff3e0; color: #f57c00; }
        .badge-clothing { background: #fce4ec; color: #c2185b; }
        .badge-accessories { background: #f3e5f5; color: #7b1fa2; }
        .badge-books { background: #e8f5e9; color: #388e3c; }
        .badge-stationery { background: #fff8e1; color: #f9a825; }
        .badge-appliances { background: #e0f2f1; color: #00796b; }
        .price {
            font-weight: bold;
            color: #667eea;
        }
        .stock-low {
            color: #f44336;
            font-weight: bold;
        }
        .stock-ok {
            color: #4caf50;
            font-weight: bold;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>📦 Gestion des Produits</h1>

    <div class="form-section">
        <h2 style="margin-bottom: 20px; color: #333;">➕ Ajouter un nouveau produit</h2>
        <form method="post" action="produits">
            <div class="form-grid">
                <div class="form-group">
                    <label>Nom du produit :</label>
                    <input type="text" name="nom" required placeholder="Ex: Laptop Dell XPS">
                </div>
                <div class="form-group">
                    <label>Catégorie :</label>
                    <select name="categorie" required>
                        <option value="Électronique">Électronique</option>
                        <option value="Mobilier">Mobilier</option>
                        <option value="Vêtements">Vêtements</option>
                        <option value="Accessoires">Accessoires</option>
                        <option value="Livres">Livres</option>
                        <option value="Papeterie">Papeterie</option>
                        <option value="Électroménager">Électroménager</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Prix unitaire (MAD) :</label>
                    <input type="number" name="prix" step="0.01" required placeholder="Ex: 12000">
                </div>
                <div class="form-group">
                    <label>Stock initial :</label>
                    <input type="number" name="stock" required placeholder="Ex: 50">
                </div>
            </div>
            <button type="submit">💾 Enregistrer le produit</button>
        </form>
    </div>

    <h2 style="margin: 30px 0 15px 0; color: #333;">📋 Liste des produits (${produits.size()})</h2>
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Catégorie</th>
            <th>Prix Unitaire</th>
            <th>Stock</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${produits}">
            <tr>
                <td>#${p.id}</td>
                <td>${p.nom}</td>
                <td>
                    <c:choose>
                        <c:when test="${p.categorie == 'Électronique'}">
                            <span class="badge badge-electronics">${p.categorie}</span>
                        </c:when>
                        <c:when test="${p.categorie == 'Mobilier'}">
                            <span class="badge badge-furniture">${p.categorie}</span>
                        </c:when>
                        <c:when test="${p.categorie == 'Vêtements'}">
                            <span class="badge badge-clothing">${p.categorie}</span>
                        </c:when>
                        <c:when test="${p.categorie == 'Accessoires'}">
                            <span class="badge badge-accessories">${p.categorie}</span>
                        </c:when>
                        <c:when test="${p.categorie == 'Livres'}">
                            <span class="badge badge-books">${p.categorie}</span>
                        </c:when>
                        <c:when test="${p.categorie == 'Papeterie'}">
                            <span class="badge badge-stationery">${p.categorie}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge badge-appliances">${p.categorie}</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td class="price">${p.prixUnitaire} MAD</td>
                <td class="${p.stock < 20 ? 'stock-low' : 'stock-ok'}">
                        ${p.stock} unités
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a href="index.jsp" class="back-link">← Retour à l'accueil</a>
</div>
</body>
</html>
