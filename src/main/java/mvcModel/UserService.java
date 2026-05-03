package mvcModel;

import entities.Users;
import jakarta.ejb.Stateless;
import jakarta.persistence.*;
import java.util.List;

@Stateless
public class UserService {

    @PersistenceContext(unitName = "wassaliPU")
    private EntityManager em;

    // LOGIN : trouver un user par login + mot de passe
    public Users login(String login, String pwd) {
        try {
            TypedQuery<Users> query = em.createNamedQuery("Users.findByLoginPwd", Users.class);
            query.setParameter(1, login);
            query.setParameter(2, pwd);
            return query.getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    // INSCRIPTION : ajouter un nouvel utilisateur
    public Users register(Users user) {
        em.persist(user);
        em.flush();
        return user;
    }

    // Vérifier si login ou email existe déjà
    public boolean loginExists(String login) {
        try {
            Long count = em.createQuery(
                "SELECT COUNT(u) FROM Users u WHERE u.login = :login", Long.class)
                .setParameter("login", login)
                .getSingleResult();
            return count > 0;
        } catch (Exception e) {
            return false;
        }
    }

    // Récupérer tous les users
    public List<Users> getAllUsers() {
        return em.createNamedQuery("Users.findAll", Users.class).getResultList();
    }
    public Users getUserByLogin(String login) {
        try {
            return em.createQuery("SELECT u FROM Users u WHERE u.login = :login", Users.class)
                     .setParameter("login", login)
                     .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }
}