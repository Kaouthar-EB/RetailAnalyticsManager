<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ventes & Analytics</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1600px;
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
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .stat-card h3 {
            font-size: 0.9em;
            text-transform: uppercase;
            margin-bottom: 10px;
            opacity: 0.9;
        }
        .stat-card .value {
            font-size: 2.5em;
            font-weight: bold;
            margin-bottom: 5px;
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
        .analytics-section {
            margin-top: 40px;
        }
        .analytics-section h2 {
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 3px solid #667eea;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 30px;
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
        tbody tr:nth-child(even) {
            background: #f9f9f9;
        }
        tbody tr:nth-child(even):hover {
            background: #f0f0f0;
        }
        .price {
            font-weight: bold;
            color: #667eea;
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
        .highlight {
            background: #fff3cd;
            padding: 2px 6px;
            border-radius: 3px;
        }
        .medal {
            font-size: 1.2em;
            margin-right: 5px;
        }
        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-style: italic;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>💰 Ventes & Analytics</h1>

    <!-- KPIs -->
    <div class="stats-grid">
        <div class="stat-card">
            <h3>💵 Chiffre d'Affaires Total</h3>
            <div class="value">
                <c:choose>
                    <c:when test="${not empty ca}">
                        <fmt:formatNumber value="${ca}" pattern="#,##0.00"/> MAD
                    </c:when>
                    <c:otherwise>
                        0.00 MAD
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <!-- Formulaire d'ajout de vente -->
    <div class="form-section">
        <h2 style="margin-bottom: 20px; color: #333;">➕ Enregistrer une nouvelle vente</h2>
        <form method="post" action="ventes">
            <div class="form-grid">
                <div class="form-group">
                    <label>Produit :</label>
                    <select name="produitId" required>
                        <option value="">-- Sélectionner un produit --</option>
                        <c:forEach var="p" items="${produits}">
                            <option value="${p.id}">
                                    ${p.nom} - ${p.prixUnitaire} MAD (Stock: ${p.stock})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Client :</label>
                    <select name="clientId" required>
                        <option value="">-- Sélectionner un client --</option>
                        <c:forEach var="c" items="${clients}">
                            <option value="${c.id}">
                                    ${c.prenom} ${c.nom} (${c.ville})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Quantité :</label>
                    <input type="number" name="quantite" min="1" value="1" required>
                </div>
            </div>
            <button type="submit">💾 Enregistrer la vente</button>
        </form>
    </div>

    <!-- Analytics -->
    <div class="analytics-section">
        <!-- Top 10 Produits les plus vendus -->
        <h2>📊 Top 10 - Produits les plus vendus</h2>
        <c:choose>
            <c:when test="${not empty topProduits}">
                <table>
                    <thead>
                    <tr>
                        <th>Rang</th>
                        <th>Produit</th>
                        <th>Quantité Totale Vendue</th>
                        <th>Chiffre d'Affaires</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${topProduits}" varStatus="status">
                        <tr>
                            <td>
                                <c:choose>
                                    <c:when test="${status.index == 0}">
                                        <span class="medal">🥇</span>#${status.index + 1}
                                    </c:when>
                                    <c:when test="${status.index == 1}">
                                        <span class="medal">🥈</span>#${status.index + 1}
                                    </c:when>
                                    <c:when test="${status.index == 2}">
                                        <span class="medal">🥉</span>#${status.index + 1}
                                    </c:when>
                                    <c:otherwise>
                                        #${status.index + 1}
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td><strong>${s[0]}</strong></td>
                            <td>${s[1]} unités</td>
                            <td class="price">
                                <fmt:formatNumber value="${s[2]}" pattern="#,##0.00"/> MAD
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">Aucune donnée disponible. Ajoutez des ventes pour voir les statistiques.</div>
            </c:otherwise>
        </c:choose>

        <!-- Analyse par Client - Panier Moyen -->
        <h2>👤 Analyse par Client - Panier Moyen</h2>
        <c:choose>
            <c:when test="${not empty panierMoyen}">
                <table>
                    <thead>
                    <tr>
                        <th>Client</th>
                        <th>Nombre d'Achats</th>
                        <th>Panier Moyen</th>
                        <th>Total Dépensé</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${panierMoyen}">
                        <tr>
                            <td><strong>${s[0]}</strong></td>
                            <td>${s[1]} achats</td>
                            <td class="price">
                                <fmt:formatNumber value="${s[2]}" pattern="#,##0.00"/> MAD
                            </td>
                            <td class="price">
                                <fmt:formatNumber value="${s[3]}" pattern="#,##0.00"/> MAD
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">Aucune donnée disponible.</div>
            </c:otherwise>
        </c:choose>

        <!-- Ventes par Catégorie -->
        <h2>📦 Ventes par Catégorie</h2>
        <c:choose>
            <c:when test="${not empty categories}">
                <table>
                    <thead>
                    <tr>
                        <th>Catégorie</th>
                        <th>Nombre de Ventes</th>
                        <th>Quantité Totale</th>
                        <th>Chiffre d'Affaires</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="s" items="${categories}">
                        <tr>
                            <td><strong>${s[0]}</strong></td>
                            <td>${s[1]} ventes</td>
                            <td>${s[2]} unités</td>
                            <td class="price">
                                <fmt:formatNumber value="${s[3]}" pattern="#,##0.00"/> MAD
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">Aucune donnée disponible.</div>
            </c:otherwise>
        </c:choose>

        <!-- Dernières Ventes -->
        <h2>🧾 Dernières Ventes (20 dernières)</h2>
        <c:choose>
            <c:when test="${not empty ventes}">
                <table>
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Date</th>
                        <th>Produit</th>
                        <th>Client</th>
                        <th>Quantité</th>
                        <th>Prix Total</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${ventes}" begin="0" end="19">
                        <tr>
                            <td>#${v.id}</td>
                            <td>
                                <fmt:formatDate value="${v.dateVente}" pattern="dd/MM/yyyy HH:mm" type="both"/>
                            </td>
                            <td>${v.produit.nom}</td>
                            <td>${v.client.prenom} ${v.client.nom}</td>
                            <td>${v.quantite}</td>
                            <td class="price">
                                <fmt:formatNumber value="${v.prixTotal}" pattern="#,##0.00"/> MAD
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">Aucune vente enregistrée. Commencez par ajouter une vente.</div>
            </c:otherwise>
        </c:choose>
    </div>

    <a href="${pageContext.request.contextPath}/index.jsp" class="back-link">← Retour à l'accueil</a>
</div>
</body>
</html>