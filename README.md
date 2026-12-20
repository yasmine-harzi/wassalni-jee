# 🚚 Wassalni JEE — Application web de gestion des colis (Java EE / MVC)

Version **Java EE** de la plateforme de livraison *Wassalni* : une application web en architecture **MVC** qui permet aux **vendeurs** de déposer des colis et aux **coursiers** de les prendre en charge.

> Mini-projet Java EE réalisé en 2026 (Licence Sciences Informatiques, ISTIC Tunis).
> La version full-stack Angular du même projet est dans le dépôt [wassalni](https://github.com/yasmine-harzi/wassalni).

## ✨ Fonctionnalités

- Inscription et connexion / déconnexion des utilisateurs (rôles vendeur et coursier)
- Espace **vendeur** : création et liste de ses colis
- Espace **coursier** : colis en attente, colis pris en charge, statut de livraison
- Persistance des données en **MySQL** via **JPA / Hibernate**

## 🛠️ Stack technique

- **Java EE** : Servlets, JSP
- **JPA / Hibernate** (entités annotées, requêtes nommées JPQL)
- **MySQL**
- Architecture **MVC**, projet Eclipse (Dynamic Web Project), serveur Apache Tomcat

## 🗂️ Architecture MVC

```
src/main/java/
├── entities/        Modèle de données JPA : Users, Profile, Vendeur, Coursier, Colis
├── mvcModel/        Services métier : UserService, ColisService
└── mvcController/   Controller.java : servlet unique (/Controller) qui route les actions
src/main/webapp/     Vues JSP : index, register, vendeur, coursier
```

## 🚀 Lancer le projet

1. Importer le projet dans **Eclipse** (*File → Import → Existing Projects into Workspace*).
2. Créer une base MySQL et adapter la connexion dans `src/main/java/META-INF/persistence.xml`.
3. Lancer sur un serveur **Apache Tomcat** puis ouvrir `http://localhost:8080/jee/`.

## 🧭 Pistes d'amélioration

- Hachage des mots de passe
- Migration vers **Spring Boot** et ajout de tests **JUnit**
