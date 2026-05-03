<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, entities.Colis, entities.Users" %>
<%
    Users activeUser = (Users) session.getAttribute("activeUser");
    List<Colis> colisList = (List<Colis>) request.getAttribute("colisList");
    Colis colisAModifier = (Colis) request.getAttribute("colisAModifier");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wassali - Espace Vendeur</title>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --violet: #7c3aed;
            --violet-light: #a78bfa;
            --pink: #ec4899;
            --bg: #0f0a1e;
            --surface: rgba(255,255,255,0.04);
            --border: rgba(167,139,250,0.2);
            --text: #f5f3ff;
            --muted: #a78bfa;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            background: var(--bg);
            font-family: 'DM Sans', sans-serif;
            color: var(--text);
            position: relative;
        }

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image: linear-gradient(rgba(124,58,237,0.05) 1px, transparent 1px),
                              linear-gradient(90deg, rgba(124,58,237,0.05) 1px, transparent 1px);
            background-size: 60px 60px;
            pointer-events: none;
        }

        .blob {
            position: fixed;
            border-radius: 50%;
            filter: blur(100px);
            opacity: 0.2;
            pointer-events: none;
        }
        .blob1 { width: 500px; height: 500px; background: var(--violet); top: -200px; left: -100px; }
        .blob2 { width: 400px; height: 400px; background: var(--pink); bottom: -150px; right: -100px; }

        /* NAVBAR */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(15,10,30,0.85);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--border);
            padding: 0 32px;
            height: 68px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .navbar-brand {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 1.3rem;
            background: linear-gradient(135deg, #fff, var(--violet-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .navbar-right {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .user-badge {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 16px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 50px;
        }

        .user-avatar {
            width: 32px;
            height: 32px;
            background: linear-gradient(135deg, var(--violet), var(--pink));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.85rem;
            font-weight: 700;
        }

        .user-name { color: var(--text); font-size: 0.9rem; font-weight: 500; }

        .btn-logout {
            padding: 8px 18px;
            background: rgba(239,68,68,0.1);
            border: 1px solid rgba(239,68,68,0.3);
            border-radius: 50px;
            color: #fca5a5;
            font-size: 0.85rem;
            text-decoration: none;
            transition: all 0.3s;
        }
        .btn-logout:hover { background: rgba(239,68,68,0.2); color: white; }

        /* MAIN */
        .main {
            max-width: 1100px;
            margin: 0 auto;
            padding: 40px 24px;
            position: relative;
            z-index: 1;
        }

        .page-header {
            margin-bottom: 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
        }

        .page-title {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 1.8rem;
            background: linear-gradient(135deg, #fff 0%, var(--violet-light) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 32px;
        }

        .stat-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            gap: 16px;
            transition: all 0.3s;
        }

        .stat-card:hover { border-color: var(--violet-light); transform: translateY(-2px); }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
        }

        .stat-icon.violet { background: rgba(124,58,237,0.2); }
        .stat-icon.green { background: rgba(16,185,129,0.2); }
        .stat-icon.pink { background: rgba(236,72,153,0.2); }

        .stat-info p { color: var(--muted); font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; }
        .stat-info h3 { font-family: 'Syne', sans-serif; font-size: 1.6rem; font-weight: 700; }

        /* FORM ADD */
        .btn-add {
            padding: 12px 24px;
            background: linear-gradient(135deg, var(--violet), var(--pink));
            border: none;
            border-radius: 12px;
            color: white;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(124,58,237,0.4); }

        .form-card {
            background: var(--surface);
            border: 1px solid rgba(16,185,129,0.3);
            border-radius: 20px;
            padding: 28px;
            margin-bottom: 28px;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .form-card h4 {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            color: var(--success);
            margin-bottom: 20px;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 16px;
        }

        .form-grid .full { grid-column: 1 / -1; }

        .form-group label {
            display: block;
            color: var(--muted);
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 7px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 14px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s;
        }

        .form-group input:focus {
            border-color: var(--success);
            box-shadow: 0 0 0 3px rgba(16,185,129,0.15);
        }

        .form-group input::placeholder { color: rgba(167,139,250,0.35); }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 20px;
        }

        .btn-submit {
            padding: 12px 28px;
            background: linear-gradient(135deg, var(--success), #059669);
            border: none;
            border-radius: 10px;
            color: white;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(16,185,129,0.3); }

        .btn-cancel {
            padding: 12px 28px;
            background: transparent;
            border: 1px solid var(--border);
            border-radius: 10px;
            color: var(--muted);
            font-family: 'DM Sans', sans-serif;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
        }
        .btn-cancel:hover { border-color: var(--violet-light); color: white; }

        /* EDIT FORM */
        .edit-card {
            background: var(--surface);
            border: 1px solid rgba(245,158,11,0.3);
            border-radius: 20px;
            padding: 28px;
            margin-bottom: 28px;
        }

        .edit-card h4 {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            color: var(--warning);
            margin-bottom: 20px;
            font-size: 1rem;
        }

        .edit-card .form-group input:focus {
            border-color: var(--warning);
            box-shadow: 0 0 0 3px rgba(245,158,11,0.15);
        }

        .btn-update {
            padding: 12px 28px;
            background: linear-gradient(135deg, var(--warning), #d97706);
            border: none;
            border-radius: 10px;
            color: white;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-update:hover { transform: translateY(-2px); }

        /* TABLE */
        .table-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
        }

        .table-card table {
            width: 100%;
            border-collapse: collapse;
        }

        .table-card thead th {
            padding: 16px 20px;
            background: rgba(124,58,237,0.1);
            color: var(--muted);
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .table-card tbody td {
            padding: 16px 20px;
            border-bottom: 1px solid rgba(167,139,250,0.08);
            font-size: 0.95rem;
        }

        .table-card tbody tr:last-child td { border-bottom: none; }

        .table-card tbody tr {
            transition: background 0.2s;
        }
        .table-card tbody tr:hover { background: rgba(124,58,237,0.05); }

        .ref-badge {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            color: var(--violet-light);
        }

        .statut-badge {
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.78rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .statut-en_attente { background: rgba(245,158,11,0.15); color: #fbbf24; border: 1px solid rgba(245,158,11,0.3); }
        .statut-pris_en_charge { background: rgba(59,130,246,0.15); color: #60a5fa; border: 1px solid rgba(59,130,246,0.3); }
        .statut-en_livraison { background: rgba(124,58,237,0.15); color: var(--violet-light); border: 1px solid rgba(124,58,237,0.3); }
        .statut-livre { background: rgba(16,185,129,0.15); color: #34d399; border: 1px solid rgba(16,185,129,0.3); }
        .statut-annule { background: rgba(239,68,68,0.15); color: #f87171; border: 1px solid rgba(239,68,68,0.3); }

        .actions { display: flex; gap: 8px; justify-content: center; }

        .btn-edit {
            padding: 7px 14px;
            background: rgba(124,58,237,0.15);
            border: 1px solid rgba(124,58,237,0.3);
            border-radius: 8px;
            color: var(--violet-light);
            font-size: 0.82rem;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-edit:hover { background: rgba(124,58,237,0.3); color: white; }

        .btn-delete {
            padding: 7px 14px;
            background: rgba(239,68,68,0.1);
            border: 1px solid rgba(239,68,68,0.25);
            border-radius: 8px;
            color: #f87171;
            font-size: 0.82rem;
            cursor: pointer;
            transition: all 0.2s;
            font-family: 'DM Sans', sans-serif;
        }
        .btn-delete:hover { background: rgba(239,68,68,0.2); color: white; }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--muted);
        }
        .empty-state .icon { font-size: 3rem; margin-bottom: 12px; }
        .empty-state p { font-size: 0.95rem; }

        .collapse { display: none; }
        .collapse.show { display: block; }
    </style>
</head>
<body>
    <div class="blob blob1"></div>
    <div class="blob blob2"></div>

    <nav class="navbar">
        <div class="navbar-brand">🚀 WASSALI</div>
        <div class="navbar-right">
            <div class="user-badge">
                <div class="user-avatar"><%= activeUser.getNom().charAt(0) %></div>
                <span class="user-name"><%= activeUser.getNom() %></span>
            </div>
            <a href="Controller?action=logout" class="btn-logout">⏻ Déconnexion</a>
        </div>
    </nav>

    <div class="main">
        <!-- Stats -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon violet">📦</div>
                <div class="stat-info">
                    <p>Total colis</p>
                    <h3><%= colisList != null ? colisList.size() : 0 %></h3>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">✅</div>
                <div class="stat-info">
                    <p>Livrés</p>
                    <h3><%= colisList != null ? colisList.stream().filter(c -> c.getStatut().toString().equals("livre")).count() : 0 %></h3>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon pink">⏳</div>
                <div class="stat-info">
                    <p>En attente</p>
                    <h3><%= colisList != null ? colisList.stream().filter(c -> c.getStatut().toString().equals("en_attente")).count() : 0 %></h3>
                </div>
            </div>
        </div>

        <!-- Header -->
        <div class="page-header">
            <h1 class="page-title">🏪 Mes Colis</h1>
            <button class="btn-add" onclick="toggleForm()">
                <span id="btn-icon">+</span> Ajouter un colis
            </button>
        </div>

        <!-- Formulaire ajout -->
        <div class="collapse" id="formAjout">
            <div class="form-card">
                <h4>📦 Nouveau colis</h4>
                <form action="Controller" method="post">
                    <input type="hidden" name="action" value="addColis"/>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>Référence</label>
                            <input type="text" name="reference" placeholder="ex: WS-006" required/>
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <input type="text" name="description" placeholder="Contenu du colis" required/>
                        </div>
                        <div class="form-group">
                            <label>Poids (kg)</label>
                            <input type="number" step="0.1" name="poids" placeholder="0.0" required/>
                        </div>
                        <div class="form-group">
                            <label>Ville</label>
                            <input type="text" name="villeLivraison" placeholder="Ville de livraison" required/>
                        </div>
                        <div class="form-group full">
                            <label>Adresse complète</label>
                            <input type="text" name="adresseLivraison" placeholder="Rue, étage, appartement..." required/>
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="button" class="btn-cancel" onclick="toggleForm()">Annuler</button>
                        <button type="submit" class="btn-submit">✓ Confirmer l'ajout</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Formulaire modification -->
        <% if (colisAModifier != null) { %>
        <div class="edit-card">
            <h4>✏️ Modifier : <%= colisAModifier.getReference() %></h4>
            <form action="Controller" method="post">
                <input type="hidden" name="action" value="updateColis"/>
                <input type="hidden" name="colisId" value="<%= colisAModifier.getColisId() %>"/>
                <div class="form-grid">
                    <div class="form-group">
                        <label>Description</label>
                        <input type="text" name="description" value="<%= colisAModifier.getDescription() %>" required/>
                    </div>
                    <div class="form-group">
                        <label>Poids (kg)</label>
                        <input type="number" step="0.1" name="poids" value="<%= colisAModifier.getPoids() %>" required/>
                    </div>
                    <div class="form-group">
                        <label>Ville</label>
                        <input type="text" name="villeLivraison" value="<%= colisAModifier.getVilleLivraison() %>" required/>
                    </div>
                    <div class="form-group full">
                        <label>Adresse</label>
                        <input type="text" name="adresseLivraison" value="<%= colisAModifier.getAdresseLivraison() %>" required/>
                    </div>
                </div>
                <div class="form-actions">
                    <a href="Controller?action=listColis" class="btn-cancel">Annuler</a>
                    <button type="submit" class="btn-update">✓ Mettre à jour</button>
                </div>
            </form>
        </div>
        <% } %>

        <!-- Table -->
        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Référence</th>
                        <th>Description</th>
                        <th>Ville</th>
                        <th>Statut</th>
                        <th style="text-align:center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (colisList != null && !colisList.isEmpty()) {
                        for (Colis c : colisList) { %>
                    <tr>
                        <td class="ref-badge"><%= c.getReference() %></td>
                        <td><%= c.getDescription() %></td>
                        <td>📍 <%= c.getVilleLivraison() %></td>
                        <td><span class="statut-badge statut-<%= c.getStatut() %>"><%= c.getStatut().toString().replace("_", " ") %></span></td>
                        <td>
                            <div class="actions">
                                <a href="Controller?action=showEditColis&colisId=<%= c.getColisId() %>" class="btn-edit">✏️ Modifier</a>
                                <form action="Controller" method="post" style="display:inline" onsubmit="return confirm('Supprimer ce colis ?');">
                                    <input type="hidden" name="action" value="deleteColis"/>
                                    <input type="hidden" name="colisId" value="<%= c.getColisId() %>"/>
                                    <button type="submit" class="btn-delete">🗑 Supprimer</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr>
                        <td colspan="5">
                            <div class="empty-state">
                                <div class="icon">📭</div>
                                <p>Aucun colis enregistré. Ajoutez votre premier colis !</p>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        function toggleForm() {
            const form = document.getElementById('formAjout');
            const icon = document.getElementById('btn-icon');
            form.classList.toggle('show');
            icon.textContent = form.classList.contains('show') ? '✕' : '+';
        }
    </script>
</body>
</html>
