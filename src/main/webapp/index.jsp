<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Retail Analytics Manager</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        h1 {
            color: #667eea;
            text-align: center;
            margin-bottom: 10px;
            font-size: 2.5em;
        }
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 40px;
            font-size: 1.1em;
        }
        .nav-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        .card {
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }
        .card a {
            color: white;
            text-decoration: none;
            font-size: 1.2em;
            font-weight: bold;
            display: block;
        }
        .card .icon {
            font-size: 3em;
            margin-bottom: 15px;
        }
        .generator-section {
            background: #f8f9fa;
            padding: 30px;
            border-radius: 10px;
            margin-top: 30px;
        }
        .generator-section h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        form {
            display: grid;
            gap: 15px;
            max-width: 600px;
            margin: 0 auto;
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
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #667eea;
        }
        button {
            background: linear-gradient(135deg, #667eea 0%, #4b84a2 100%);
            color: white;
            padding: 15px;
            border: none;
            border-radius: 5px;
            font-size: 1.1em;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s;
        }
        button:hover {
            transform: scale(1.05);
        }
        .stats-preview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 30px;
        }
        .stat-box {
            background: white;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            border-left: 4px solid #667eea;
        }
        .stat-box .number {
            font-size: 2em;
            font-weight: bold;
            color: #667eea;
        }
        .stat-box .label {
            color: #666;
            margin-top: 5px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>🛒 Retail Analytics Manager</h1>
    <p class="subtitle">Système de gestion et d'analyse des ventes</p>

    <div class="nav-cards">
        <div class="card">
            <div class="icon">📦</div>
            <a href="produits">Gestion des Produits</a>
        </div>
        <div class="card">
            <div class="icon">👥</div>
            <a href="clients">Gestion des Clients</a>
        </div>
        <div class="card">
            <div class="icon">💰</div>
            <a href="ventes">Ventes & Analytics</a>
        </div>
    </div>

    <div class="generator-section">
        <h2> Génération de Données de Test</h2>
        <form method="post" action="generate">
            <div class="form-group">
                <label for="nbVentes">Nombre de ventes à générer :</label>
                <input type="number"
                       id="nbVentes"
                       name="nbVentes"
                       value="10000"
                       min="100"
                       step="100"
                       required>
            </div>
            <button type="submit"> Générer les données</button>
        </form>

        
    </div>
</div>
</body>
</html>