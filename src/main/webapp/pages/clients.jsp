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
    <title>Gestion des Clients</title>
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
        input {
            padding: 10px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
        }
        input:focus {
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
        .email {
            color: #667eea;
        }
        .ville {
            display: inline-block;
            padding: 5px 12px;
            background: #e3f2fd;
            color: #1976d2;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 600;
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
    <h1>👥 Gestion des Clients</h1>

    <div class="form-section">
        <h2 style="margin-bottom: 20px; color: #333;">➕ Ajouter un nouveau client</h2>
        <form method="post" action="clients">
            <div class="form-grid">
                <div class="form-group">
                    <label>Nom :</label>
                    <input type="text" name="nom" required placeholder="Ex: Alami">
                </div>
                <div class="form-group">
                    <label>Prénom :</label>
                    <input type="text" name="prenom" required placeholder="Ex: Mohamed">
                </div>
                <div class="form-group">
                    <label>Email :</label>
                    <input type="email" name="email" required placeholder="Ex: mohamed.alami@email.ma">
                </div>
                <div class="form-group">
                    <label>Ville :</label>
                    <input type="text" name="ville" required placeholder="Ex: Casablanca">
                </div>
            </div>
            <button type="submit">💾 Enregistrer le client</button>
        </form>
    </div>

    <h2 style="margin: 30px 0 15px 0; color: #333;">📋 Liste des clients (${clients.size()})</h2>
    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nom Complet</th>
            <th>Email</th>
            <th>Ville</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${clients}">
            <tr>
                <td>#${c.id}</td>
                <td><strong>${c.prenom} ${c.nom}</strong></td>
                <td class="email">${c.email}</td>
                <td><span class="ville">${c.ville}</span></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a href="index.jsp" class="back-link">← Retour à l'accueil</a>
</div>
</body>
</html>