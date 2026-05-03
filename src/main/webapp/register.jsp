<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wassali - Inscription</title>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --violet: #7c3aed;
            --violet-light: #a78bfa;
            --violet-dark: #4c1d95;
            --pink: #ec4899;
            --bg: #0f0a1e;
            --text: #f5f3ff;
            --muted: #a78bfa;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            background: var(--bg);
            font-family: 'DM Sans', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
            position: relative;
            overflow-x: hidden;
        }

        .blob {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.3;
            animation: float 8s ease-in-out infinite;
        }
        .blob1 { width: 500px; height: 500px; background: var(--violet); top: -200px; right: -150px; }
        .blob2 { width: 350px; height: 350px; background: var(--pink); bottom: -100px; left: -100px; animation-delay: -4s; }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-25px); }
        }

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image: linear-gradient(rgba(124,58,237,0.07) 1px, transparent 1px),
                              linear-gradient(90deg, rgba(124,58,237,0.07) 1px, transparent 1px);
            background-size: 60px 60px;
        }

        .container {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 520px;
            animation: slideUp 0.7s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo {
            text-align: center;
            margin-bottom: 32px;
        }

        .logo h1 {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 2rem;
            background: linear-gradient(135deg, #fff 0%, var(--violet-light) 50%, var(--pink) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .logo p { color: var(--muted); font-size: 0.85rem; margin-top: 4px; }

        .card {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(167,139,250,0.2);
            border-radius: 24px;
            padding: 40px;
            backdrop-filter: blur(20px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.4), inset 0 1px 0 rgba(255,255,255,0.08);
        }

        .card h2 {
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 1.4rem;
            color: var(--text);
            margin-bottom: 6px;
        }

        .card > p {
            color: var(--muted);
            font-size: 0.9rem;
            margin-bottom: 28px;
        }

        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group { margin-bottom: 18px; }

        label {
            display: block;
            color: var(--muted);
            font-size: 0.75rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 7px;
        }

        input, select {
            width: 100%;
            padding: 13px 16px;
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(167,139,250,0.25);
            border-radius: 12px;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            outline: none;
            appearance: none;
        }

        select {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%23a78bfa' stroke-width='2' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            cursor: pointer;
        }

        select option { background: #1a0f3a; color: white; }

        input:focus, select:focus {
            border-color: var(--violet-light);
            background: rgba(124,58,237,0.1);
            box-shadow: 0 0 0 4px rgba(124,58,237,0.15);
        }

        input::placeholder { color: rgba(167,139,250,0.4); }

        .role-selector {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 18px;
        }

        .role-option {
            position: relative;
        }

        .role-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            width: 0;
        }

        .role-option label {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 8px;
            padding: 16px;
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(167,139,250,0.2);
            border-radius: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: none;
            letter-spacing: 0;
            font-size: 0.9rem;
            color: var(--muted);
        }

        .role-option label span.icon { font-size: 1.8rem; }

        .role-option input[type="radio"]:checked + label {
            border-color: var(--violet-light);
            background: rgba(124,58,237,0.15);
            color: white;
            box-shadow: 0 0 0 3px rgba(124,58,237,0.2);
        }

        .role-option label:hover {
            border-color: rgba(167,139,250,0.5);
            background: rgba(124,58,237,0.08);
        }

        .error-msg {
            background: rgba(239,68,68,0.1);
            border: 1px solid rgba(239,68,68,0.3);
            border-radius: 12px;
            padding: 12px 16px;
            color: #fca5a5;
            font-size: 0.9rem;
            margin-bottom: 20px;
        }

        .btn-register {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, var(--violet) 0%, var(--pink) 100%);
            border: none;
            border-radius: 12px;
            color: white;
            font-family: 'Syne', sans-serif;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 8px;
        }

        .btn-register:hover { transform: translateY(-2px); box-shadow: 0 15px 35px rgba(124,58,237,0.4); }

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: var(--muted);
            font-size: 0.9rem;
        }

        .login-link a {
            color: var(--violet-light);
            text-decoration: none;
            font-weight: 500;
        }

        .login-link a:hover { color: white; }

        .section-title {
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: rgba(167,139,250,0.5);
            margin: 20px 0 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-title::after {
            content: '';
            flex: 1;
            height: 1px;
            background: rgba(167,139,250,0.15);
        }
    </style>
</head>
<body>
    <div class="blob blob1"></div>
    <div class="blob blob2"></div>

    <div class="container">
        <div class="logo">
            <h1>🚀 WASSALI</h1>
            <p>Créez votre compte en quelques secondes</p>
        </div>

        <div class="card">
            <h2>Rejoignez-nous ! ✨</h2>
            <p>Remplissez les informations ci-dessous</p>

            <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg">⚠️ <%= request.getAttribute("error") %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/Controller">
                <input type="hidden" name="action" value="register"/>

                <div class="section-title">Identifiants</div>
                <div class="row">
                    <div class="form-group">
                        <label>Login</label>
                        <input type="text" name="login" placeholder="ex: john123" required/>
                    </div>
                    <div class="form-group">
                        <label>Mot de passe</label>
                        <input type="password" name="pwd" placeholder="••••••••" required/>
                    </div>
                </div>

                <div class="section-title">Informations personnelles</div>
                <div class="row">
                    <div class="form-group">
                        <label>Nom</label>
                        <input type="text" name="nom" placeholder="Votre nom" required/>
                    </div>
                    <div class="form-group">
                        <label>Prénom</label>
                        <input type="text" name="prenom" placeholder="Votre prénom" required/>
                    </div>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" placeholder="vous@email.com" required/>
                </div>

                <div class="form-group">
                    <label>Téléphone</label>
                    <input type="text" name="telephone" placeholder="+216 XX XXX XXX"/>
                </div>

                <div class="section-title">Votre rôle</div>
                <div class="role-selector">
                    <div class="role-option">
                        <input type="radio" name="role" id="role-vendeur" value="vendeur" checked/>
                        <label for="role-vendeur">
                            <span class="icon">🏪</span>
                            Vendeur
                        </label>
                    </div>
                    <div class="role-option">
                        <input type="radio" name="role" id="role-coursier" value="coursier"/>
                        <label for="role-coursier">
                            <span class="icon">🚚</span>
                            Coursier
                        </label>
                    </div>
                </div>

                <button type="submit" class="btn-register">Créer mon compte →</button>
            </form>

            <div class="login-link">
                Déjà inscrit ? <a href="index.jsp">Se connecter</a>
            </div>
        </div>
    </div>
</body>
</html>
