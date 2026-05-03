package mvcController;

import entities.Colis;
import entities.Coursier;
import entities.Users;
import entities.Vendeur;
import jakarta.ejb.EJB;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import mvcModel.ColisService;
import mvcModel.UserService;

import java.io.IOException;
import java.util.List;

@WebServlet("/Controller")
public class Controller extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @EJB
    private UserService userService;

    @EJB
    private ColisService colisService;

    public Controller() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null) {
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        // 🔐 LOGIN
        if ("login".equals(action)) {
            String login = request.getParameter("login");
            String pwd = request.getParameter("pwd");

            Users user = userService.login(login, pwd);

            if (user != null) {
                HttpSession session = request.getSession(true);
                session.setMaxInactiveInterval(3600); // Augmenté à 30min pour éviter les déco surprises
                session.setAttribute("activeUser", user);

                response.sendRedirect("Controller?action=listColis");
            } else {
                request.setAttribute("error", "Login ou mot de passe incorrect");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        }

        // 🚪 LOGOUT
        else if ("logout".equals(action)) {
            request.getSession().invalidate();
            response.sendRedirect("index.jsp");
        }
        else if ("register".equals(action)) {
            String login     = request.getParameter("login");
            String pwd       = request.getParameter("pwd");
            String nom       = request.getParameter("nom");
            String prenom    = request.getParameter("prenom");
            String email     = request.getParameter("email");
            String telephone = request.getParameter("telephone");
            String role      = request.getParameter("role");

            // ✅ Vérifier si login existe déjà AVANT d'essayer
            if (userService.loginExists(login)) {
                request.setAttribute("error", "❌ Ce login est déjà utilisé, choisissez un autre !");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }

            try {
                Users newUser = new Users();
                newUser.setLogin(login);
                newUser.setPwd(pwd);
                newUser.setNom(nom);
                newUser.setPrenom(prenom);
                newUser.setEmail(email);
                newUser.setTelephone(telephone);
                newUser.setRole(Users.Role.valueOf(role));

                Users userCree = userService.register(newUser);

                if ("vendeur".equals(role) && userCree != null) {
                    Vendeur vendeur = new Vendeur();
                    vendeur.setUser(userCree);
                    vendeur.setNomBoutique("Boutique " + prenom);
                    vendeur.setAdresseBoutique("");
                    colisService.addVendeur(vendeur);
                }

                if ("coursier".equals(role) && userCree != null) {
                    Coursier coursier = new Coursier();
                    coursier.setUser(userCree);
                    coursier.setVehicule("");
                    coursier.setDisponible(1);
                    coursier.setZone("");
                    colisService.addCoursier(coursier);
                }

                response.sendRedirect("index.jsp");

            } catch (Exception e) {
                // ✅ Au lieu d'une page d'erreur laide, on affiche un message propre
                request.setAttribute("error", "❌ Erreur lors de l'inscription : " + e.getMessage());
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        }

        // 📦 LIST COLIS
        else if ("listColis".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("activeUser") == null) {
                request.getRequestDispatcher("index.jsp").forward(request, response);
                return;
            }

            Users user = (Users) session.getAttribute("activeUser");
            List<Colis> colisList;

            if (user.getRole() == Users.Role.coursier) {
                response.sendRedirect("Controller?action=pageCoursier");
                return;
            } else if (user.getRole() == Users.Role.vendeur) {
                // 1. Récupérer le vendeur correspondant à l'utilisateur[cite: 5]
                Vendeur vendeur = colisService.getVendeurByUserId(user.getUserId()); 
                
                if (vendeur != null) {
                    // 2. Filtrer par le VendeurId réel (et non le UserId)
                    colisList = colisService.getColisByVendeur(vendeur.getVendeurId()); 
                } else {
                    colisList = new java.util.ArrayList<>();
                }
            } else {
                colisList = colisService.getAllColis();
            }

            request.setAttribute("colisList", colisList);
            request.setAttribute("vendeurs", colisService.getAllVendeurs());
            request.setAttribute("coursiers", colisService.getAllCoursiers());

            if (user.getRole() == Users.Role.vendeur) {
                request.getRequestDispatcher("vendeur.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("colis.jsp").forward(request, response);
            }
        }

        // ➕ ADD COLIS
        else if ("addColis".equals(action)) {
            try {
                HttpSession session = request.getSession(false);
                if (session == null || session.getAttribute("activeUser") == null) {
                    response.sendRedirect("index.jsp");
                    return;
                }
                Users user = (Users) session.getAttribute("activeUser");

                String reference    = request.getParameter("reference");
                String description  = request.getParameter("description");
                String poidsStr     = request.getParameter("poids");
                String ville        = request.getParameter("villeLivraison");
                String adresse      = request.getParameter("adresseLivraison");

                Vendeur vendeur = colisService.getVendeurByUserId(user.getUserId());

                // 🔴 DEBUG TEMPORAIRE — à retirer après
                System.out.println(">>> addColis: userId=" + user.getUserId() + " | vendeur=" + vendeur);

                if (vendeur != null && description != null && poidsStr != null) {
                    Colis nouveauColis = new Colis();
                    nouveauColis.setReference(reference);
                    nouveauColis.setDescription(description);
                    nouveauColis.setPoids(Double.parseDouble(poidsStr));
                    nouveauColis.setVilleLivraison(ville);
                    nouveauColis.setAdresseLivraison(adresse);
                    nouveauColis.setStatut(Colis.Statut.en_attente);
                    nouveauColis.setDateCreation(new java.util.Date());
                    nouveauColis.setVendeur(vendeur);
                    colisService.addColis(nouveauColis);
                } else {
                    System.out.println(">>> ERREUR: vendeur null ou champs manquants !");
                }

                response.sendRedirect("Controller?action=listColis");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("Controller?action=listColis");
            }
        }
        // 🗑 DELETE
        else if ("deleteColis".equals(action)) {
            // CORRECTION : Vérification que l'ID est bien reçu avant de supprimer en base[cite: 8]
            String idStr = request.getParameter("colisId");
            if (idStr != null) {
                int id = Integer.parseInt(idStr);
                colisService.deleteColis(id);
            }
            response.sendRedirect("Controller?action=listColis");
        }

        // ✏️ UPDATE
        else if ("updateColis".equals(action)) {
            int id = Integer.parseInt(request.getParameter("colisId"));
            Colis colis = colisService.getColisById(id);

            colis.setDescription(request.getParameter("description"));
            colis.setPoids(Double.parseDouble(request.getParameter("poids")));
            colis.setAdresseLivraison(request.getParameter("adresseLivraison"));
            colis.setVilleLivraison(request.getParameter("villeLivraison"));

            // Optionnel : ne changer le statut que si le paramètre existe
            String statutParam = request.getParameter("statut");
            if (statutParam != null) {
                try {
                    colis.setStatut(Colis.Statut.valueOf(statutParam));
                } catch (Exception e) {
                    // garde le statut actuel si erreur
                }
            }

            colisService.updateColis(colis);
            response.sendRedirect("Controller?action=listColis");
        }

        // 📋 PAGE COURSIER
        else if ("pageCoursier".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("activeUser") == null) {
                request.getRequestDispatcher("index.jsp").forward(request, response);
                return;
            }

            Users user = (Users) session.getAttribute("activeUser");

            // ✅ Direct sans boucler sur tous les coursiers
            Coursier monCoursier = colisService.getCoursierByUserId(user.getUserId());
            int monId = (monCoursier != null) ? monCoursier.getCoursierId() : -1;

            request.setAttribute("monCoursierId", monId);
            request.setAttribute("colisDisponibles", colisService.getColisEnAttente());

            if (monId != -1) {
                request.setAttribute("mesColis", colisService.getColisByCoursier(monId));
            } else {
                request.setAttribute("mesColis", new java.util.ArrayList<>());
            }

            request.getRequestDispatcher("coursier.jsp").forward(request, response);
        }

        // ✅ COURSIER PREND UN COLIS
        else if ("prendreEnCharge".equals(action)) {
            HttpSession session = request.getSession(false);
            Users user = (Users) session.getAttribute("activeUser");

            int colisId = Integer.parseInt(request.getParameter("colisId"));

            // ✅ Direct sans boucler
            Coursier monCoursier = colisService.getCoursierByUserId(user.getUserId());

            if (monCoursier != null) {
                colisService.prendreEnCharge(colisId, monCoursier.getCoursierId());
            }

            response.sendRedirect("Controller?action=pageCoursier");
        }

        // ✏️ COURSIER MET A JOUR STATUT
        else if ("updateStatutCoursier".equals(action)) {
            int colisId = Integer.parseInt(request.getParameter("colisId"));
            Colis colis = colisService.getColisById(colisId);
            
            String statutStr = request.getParameter("statut");
            if (statutStr != null) {
                colis.setStatut(Colis.Statut.valueOf(statutStr));
            }
            
            String date = request.getParameter("dateLivraison");
            if (date != null && !date.isEmpty()) {
                colis.setDateLivraison(java.sql.Date.valueOf(date)); // Utilisation de Date SQL pour la BDD
            }
            colisService.updateColis(colis);
            response.sendRedirect("Controller?action=pageCoursier");
        }

        // 🔍 SHOW EDIT
        else if ("showEditColis".equals(action)) {
            int id = Integer.parseInt(request.getParameter("colisId"));
            Colis colis = colisService.getColisById(id);
            request.setAttribute("colisAModifier", colis);
            
            // CORRECTION : On renvoie la liste filtrée pour le vendeur même en mode édition[cite: 7]
            Users user = (Users) request.getSession().getAttribute("activeUser");
            if (user.getRole() == Users.Role.vendeur) {
            	Vendeur v = colisService.getVendeurByUserId(user.getUserId());
            	if (v != null) {
            	    request.setAttribute("colisList", colisService.getColisByVendeur(v.getVendeurId()));
            	} else {
            	    request.setAttribute("colisList", new java.util.ArrayList<>());
            	}
            } else {
                request.setAttribute("colisList", colisService.getAllColis());
            }
            
            request.setAttribute("vendeurs", colisService.getAllVendeurs());
            request.setAttribute("coursiers", colisService.getAllCoursiers());
            request.getRequestDispatcher("vendeur.jsp").forward(request, response);
        }
        else {
            response.sendRedirect("index.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}