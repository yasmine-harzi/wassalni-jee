<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, entities.*" %>
<%
Users activeUser = (Users) session.getAttribute("activeUser");
List<Colis> colisDisponibles = (List<Colis>) request.getAttribute("colisDisponibles");
List<Colis> mesColis = (List<Colis>) request.getAttribute("mesColis");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wassali - Espace Coursier</title>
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
            opacity: 0.18;
            pointer-events: none;
        }
        .blob1 { width: 500px; height: 500px; background: var(--violet); top: -200px; right: -100px; }
        .blob2 { width: 400px; height: 400px; background: var(--pink); bottom: -150px; left: -100px; }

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
        }

        .navbar-right { display: flex; align-items: center; gap: 16px; }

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
            width: 32px; height: 32px;
            background: linear-gradient(135deg, var(--violet), var(--pink));
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 0.85rem; font-weight: 700;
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

        .main {
            max-width: 1100px;
            margin: 0 auto;
            padding: 40px 24px;
            position: relative;
            z-index: 1;
        }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 36px;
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
            width: 48px; height: 48px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.4rem;
        }
        .stat-icon.violet { background: rgba(124,58,237,0.2); }
        .stat-icon.green { background: rgba(16,185,129,0.2); }
        .stat-icon.pink { background: rgba(236,72,153,0.2); }

        .stat-info p { color: var(--muted); font-size: 0.78rem; text-transform: uppercase; letter-spacing: 1px; }
        .stat-info h3 { font-family: 'Syne', sans-serif; font-size: 1.6rem; font-weight: 700; }

        .section-title {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 1.1rem;
            color: var(--text);
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title .count {
            padding: 2px 10px;
            background: rgba(124,58,237,0.2);
            border: 1px solid rgba(124,58,237,0.3);
            border-radius: 50px;
            font-size: 0.8rem;
            color: var(--violet-light);
        }

        .table-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 36px;
        }

        .table-card table { width: 100%; border-collapse: collapse; }

        .table-card thead th {
            padding: 14px 20px;
            background: rgba(124,58,237,0.08);
            color: var(--muted);
            font-size: 0.73rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        .table-card tbody td {
            padding: 16px 20px;
            border-bottom: 1px solid rgba(167,139,250,0.07);
            font-size: 0.93rem;
        }

        .table-card tbody tr:last-child td { border-bottom: none; }
        .table-card tbody tr:hover { background: rgba(124,58,237,0.04); }

        .ref-badge {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            color: var(--violet-light);
        }

        .statut-badge {
            padding: 4px 12px;
            border-radius: 50px;
            font-size: 0.76rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .statut-en_attente { background: rgba(245,158,11,0.15); color: #fbbf24; border: 1px solid rgba(245,158,11,0.3); }
        .statut-pris_en_charge { background: rgba(59,130,246,0.15); color: #60a5fa; border: 1px solid rgba(59,130,246,0.3); }
        .statut-en_livraison { background: rgba(124,58,237,0.15); color: var(--violet-light); border: 1px solid rgba(124,58,237,0.3); }
        .statut-livre { background: rgba(16,185,129,0.15); color: #34d399; border: 1px solid rgba(16,185,129,0.3); }
        .statut-annule { background: rgba(239,68,68,0.15); color: #f87171; border: 1px solid rgba(239,68,68,0.3); }

        .btn-prendre {
            padding: 8px 18px;
            background: linear-gradient(135deg, var(--success), #059669);
            border: none;
            border-radius: 8px;
            color: white;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 0.82rem;
            cursor: pointer;
            transition: all 0.3s;
            white-space: nowrap;
        }
        .btn-prendre:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(16,185,129,0.35); }

        /* UPDATE FORM inline */
        .update-form {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .update-form select, .update-form input[type="date"] {
            padding: 8px 12px;
            background: rgba(255,255,255,0.06);
            border: 1px solid var(--border);
            border-radius: 8px;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 0.85rem;
            outline: none;
            transition: all 0.3s;
            appearance: none;
        }

        .update-form select:focus, .update-form input[type="date"]:focus {
            border-color: var(--warning);
            box-shadow: 0 0 0 3px rgba(245,158,11,0.15);
        }

        .update-form select option { background: #1a0f3a; }

        .btn-update {
            padding: 8px 16px;
            background: rgba(245,158,11,0.15);
            border: 1px solid rgba(245,158,11,0.3);
            border-radius: 8px;
            color: #fbbf24;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 0.82rem;
            cursor: pointer;
            transition: all 0.3s;
            white-space: nowrap;
        }
        .btn-update:hover { background: rgba(245,158,11,0.25); color: white; }

        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: var(--muted);
        }
        .empty-state .icon { font-size: 2.5rem; margin-bottom: 10px; }
        .empty-state p { font-size: 0.9rem; }
    </style>
</head>
<body>
    <div class="blob blob1"></div>
    <div class="blob blob2"></div>

    <nav class="navbar">
        <div class="navbar-brand">🚀 WASSALI</div>
        <div class="navbar-right">
            <div class="user-badge">
                <div class="user-avatar"><%= activeUser.getPrenom().charAt(0) %></div>
                <span class="user-name"><%= activeUser.getPrenom() %></span>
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
                    <p>Disponibles</p>
                    <h3><%= colisDisponibles != null ? colisDisponibles.size() : 0 %></h3>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon pink">🚚</div>
                <div class="stat-info">
                    <p>Mes colis</p>
                    <h3><%= mesColis != null ? mesColis.size() : 0 %></h3>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon green">✅</div>
                <div class="stat-info">
                    <p>Livrés</p>
                    <h3><%= mesColis != null ? mesColis.stream().filter(c -> c.getStatut().toString().equals("livre")).count() : 0 %></h3>
                </div>
            </div>
        </div>

        <!-- Colis disponibles -->
        <div class="section-title">
            📦 Colis disponibles
            <span class="count"><%= colisDisponibles != null ? colisDisponibles.size() : 0 %></span>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Référence</th>
                        <th>Description</th>
                        <th>Poids</th>
                        <th>Ville</th>
                        <th>Adresse</th>
                        <th style="text-align:center">Action</th>
                    </tr>
                </thead>
                <tbody>
                <% if (colisDisponibles != null && !colisDisponibles.isEmpty()) {
                    for (Colis c : colisDisponibles) { %>
                <tr>
                    <td class="ref-badge"><%= c.getReference() %></td>
                    <td><%= c.getDescription() %></td>
                    <td><%= c.getPoids() %> kg</td>
                    <td>📍 <%= c.getVilleLivraison() %></td>
                    <td style="color:var(--muted); font-size:0.85rem"><%= c.getAdresseLivraison() %></td>
                    <td style="text-align:center">
                        <form method="post" action="Controller">
                            <input type="hidden" name="action" value="prendreEnCharge"/>
                            <input type="hidden" name="colisId" value="<%= c.getColisId() %>"/>
                            <button type="submit" class="btn-prendre">🤝 Prendre en charge</button>
                        </form>
                    </td>
                </tr>
                <% } } else { %>
                <tr><td colspan="6"><div class="empty-state"><div class="icon">🎉</div><p>Aucun colis disponible pour le moment.</p></div></td></tr>
                <% } %>
                </tbody>
            </table>
        </div>

        <!-- Mes colis -->
        <div class="section-title">
            🗂️ Mes colis en cours
            <span class="count"><%= mesColis != null ? mesColis.size() : 0 %></span>
        </div>

        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Référence</th>
                        <th>Description</th>
                        <th>Adresse</th>
                        <th>Statut</th>
                        <th>Date livraison</th>
                        <th>Mettre à jour</th>
                    </tr>
                </thead>
                <tbody>
                <% if (mesColis != null && !mesColis.isEmpty()) {
                    for (Colis c : mesColis) { %>
                <tr>
                    <td class="ref-badge"><%= c.getReference() %></td>
                    <td><%= c.getDescription() %></td>
                    <td style="color:var(--muted); font-size:0.85rem"><%= c.getAdresseLivraison() %>, <%= c.getVilleLivraison() %></td>
                    <td><span class="statut-badge statut-<%= c.getStatut() %>"><%= c.getStatut().toString().replace("_"," ") %></span></td>
                    <td style="color:var(--muted)"><%= c.getDateLivraison() != null ? c.getDateLivraison() : "—" %></td>
                    <td>
                        <form method="post" action="Controller" class="update-form">
                            <input type="hidden" name="action" value="updateStatutCoursier"/>
                            <input type="hidden" name="colisId" value="<%= c.getColisId() %>"/>
                            <select name="statut">
                                <option value="pris_en_charge">Pris en charge</option>
                                <option value="en_livraison">En livraison</option>
                                <option value="livre">Livré</option>
                                <option value="annule">Annulé</option>
                            </select>
                            <input type="date" name="dateLivraison"/>
                            <button type="submit" class="btn-update">✓ Màj</button>
                        </form>
                    </td>
                </tr>
                <% } } else { %>
                <tr><td colspan="6"><div class="empty-state"><div class="icon">📭</div><p>Aucun colis en cours.</p></div></td></tr>
                <% } %>
                </tbody>
            </table>
        </div>

    </div>
</body>
</html>
