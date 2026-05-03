<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Wassali - Connexion</title>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --violet: #7c3aed;
            --violet-light: #a78bfa;
            --violet-dark: #4c1d95;
            --pink: #ec4899;
            --bg: #0f0a1e;
            --card: rgba(255,255,255,0.05);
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
            overflow: hidden;
            position: relative;
        }

        /* Animated background blobs */
        .blob {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.35;
            animation: float 8s ease-in-out infinite;
        }
        .blob1 { width: 500px; height: 500px; background: var(--violet); top: -150px; left: -150px; animation-delay: 0s; }
        .blob2 { width: 400px; height: 400px; background: var(--pink); bottom: -100px; right: -100px; animation-delay: -3s; }
        .blob3 { width: 300px; height: 300px; background: #06b6d4; top: 50%; left: 50%; transform: translate(-50%,-50%); animation-delay: -6s; }

        @keyframes float {
            0%, 100% { transform: translateY(0) scale(1); }
            50% { transform: translateY(-30px) scale(1.05); }
        }

        /* Grid overlay */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image: linear-gradient(rgba(124,58,237,0.08) 1px, transparent 1px),
                              linear-gradient(90deg, rgba(124,58,237,0.08) 1px, transparent 1px);
            background-size: 60px 60px;
            z-index: 0;
        }

        .container {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 440px;
            padding: 20px;
            animation: slideUp 0.7s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo {
            text-align: center;
            margin-bottom: 40px;
        }

        .logo-icon {
            font-size: 48px;
            display: block;
            margin-bottom: 8px;
            animation: bounce 2s ease-in-out infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }

        .logo h1 {
            font-family: 'Syne', sans-serif;
            font-weight: 800;
            font-size: 2.5rem;
            background: linear-gradient(135deg, #fff 0%, var(--violet-light) 50%, var(--pink) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -1px;
        }

        .logo p {
            color: var(--muted);
            font-size: 0.9rem;
            margin-top: 4px;
        }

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
            font-size: 1.5rem;
            color: var(--text);
            margin-bottom: 8px;
        }

        .card p {
            color: var(--muted);
            font-size: 0.9rem;
            margin-bottom: 32px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            color: var(--muted);
            font-size: 0.8rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 14px 18px;
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(167,139,250,0.25);
            border-radius: 12px;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 1rem;
            transition: all 0.3s ease;
            outline: none;
        }

        input:focus {
            border-color: var(--violet-light);
            background: rgba(124,58,237,0.1);
            box-shadow: 0 0 0 4px rgba(124,58,237,0.15);
        }

        input::placeholder { color: rgba(167,139,250,0.4); }

        .error-msg {
            background: rgba(239,68,68,0.1);
            border: 1px solid rgba(239,68,68,0.3);
            border-radius: 12px;
            padding: 12px 16px;
            color: #fca5a5;
            font-size: 0.9rem;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-login {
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
            position: relative;
            overflow: hidden;
            margin-top: 8px;
        }

        .btn-login::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(255,255,255,0.2), transparent);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .btn-login:hover { transform: translateY(-2px); box-shadow: 0 15px 35px rgba(124,58,237,0.4); }
        .btn-login:hover::before { opacity: 1; }
        .btn-login:active { transform: translateY(0); }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 24px 0;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: rgba(167,139,250,0.2);
        }

        .divider span { color: var(--muted); font-size: 0.8rem; }

        .btn-register {
            width: 100%;
            padding: 14px;
            background: transparent;
            border: 1px solid rgba(167,139,250,0.3);
            border-radius: 12px;
            color: var(--violet-light);
            font-family: 'DM Sans', sans-serif;
            font-weight: 500;
            font-size: 0.95rem;
            cursor: pointer;
            text-decoration: none;
            display: block;
            text-align: center;
            transition: all 0.3s ease;
        }

        .btn-register:hover {
            background: rgba(124,58,237,0.1);
            border-color: var(--violet-light);
            color: white;
        }
    </style>
</head>
<body>
    <div class="blob blob1"></div>
    <div class="blob blob2"></div>
    <div class="blob blob3"></div>

    <div class="container">
        <div class="logo">
            <span class="logo-icon">🚀</span>
            <h1>WASSALI</h1>
            <p>Plateforme de livraison intelligente</p>
        </div>

        <div class="card">
            <h2>Bon retour ! 👋</h2>
            <p>Connectez-vous à votre espace</p>

            <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg">
                ⚠️ <%= request.getAttribute("error") %>
            </div>
            <% } %>

            <form method="get" action="Controller">
                <input type="hidden" name="action" value="login"/>
                <div class="form-group">
                    <label>Login</label>
                    <input type="text" name="login" placeholder="Votre identifiant" required/>
                </div>
                <div class="form-group">
                    <label>Mot de passe</label>
                    <input type="password" name="pwd" placeholder="••••••••" required/>
                </div>
                <button type="submit" class="btn-login">Se connecter →</button>
            </form>

            <div class="divider"><span>ou</span></div>
            <a href="register.jsp" class="btn-register">Créer un compte</a>
        </div>
    </div>
</body>
</html>
