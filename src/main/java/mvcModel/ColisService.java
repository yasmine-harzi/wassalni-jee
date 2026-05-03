package mvcModel;

import entities.Colis;
import entities.Coursier;
import entities.Vendeur;
import jakarta.ejb.Stateless;
import jakarta.persistence.*;
import java.util.List;

@Stateless
public class ColisService {

    @PersistenceContext(unitName = "wassaliPU")
    private EntityManager em;

    // Récupérer tous les colis
    public List<Colis> getAllColis() {
        return em.createNamedQuery("Colis.findAll", Colis.class).getResultList();
    }

    // Colis d'un vendeur
    public List<Colis> getColisByVendeur(int vendeurId) {
        TypedQuery<Colis> q = em.createNamedQuery("Colis.findByVendeur", Colis.class);
        q.setParameter(1, vendeurId);
        return q.getResultList();
    }

    // Colis d'un coursier
    public List<Colis> getColisByCoursier(int coursierId) {
        TypedQuery<Colis> q = em.createNamedQuery("Colis.findByCoursier", Colis.class);
        q.setParameter(1, coursierId);
        return q.getResultList();
    }

    // Ajouter un colis
    public void addColis(Colis colis) {
        em.persist(colis);
    }

    // Modifier un colis
    public void updateColis(Colis colis) {
        em.merge(colis);
    }

    // Supprimer un colis par ID
    public List<Colis> deleteColis(int colisId) {
        Colis c = em.find(Colis.class, colisId);
        if (c != null) em.remove(c);
        return getAllColis();
    }

    // Trouver un colis par ID
    public Colis getColisById(int colisId) {
        return em.find(Colis.class, colisId);
    }

    // Récupérer tous les vendeurs (pour le formulaire)
    public List<Vendeur> getAllVendeurs() {
        return em.createNamedQuery("Vendeur.findAll", Vendeur.class).getResultList();
    }

    // Récupérer tous les coursiers (pour affectation)
    public List<Coursier> getAllCoursiers() {
        return em.createNamedQuery("Coursier.findAll", Coursier.class).getResultList();
    }

    public Vendeur getVendeurByUserId(int userId) {
        try {
            return em.createQuery("SELECT v FROM Vendeur v WHERE v.user.userId = :id", Vendeur.class)
                     .setParameter("id", userId)
                     .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    public Coursier getCoursierById(int coursierId) {
        return em.find(Coursier.class, coursierId);
    }
 // Colis sans coursier (en attente)
    public List<Colis> getColisEnAttente() {
        return em.createNamedQuery("Colis.findEnAttente", Colis.class).getResultList();
    }

    // Coursier prend un colis
    public void prendreEnCharge(int colisId, int coursierId) {
        Colis c = em.find(Colis.class, colisId);
        Coursier cr = em.find(Coursier.class, coursierId);
        if (c != null && cr != null) {
            c.setCoursier(cr);
            c.setStatut(Colis.Statut.pris_en_charge);
            em.merge(c);
        }
    }
    public void addVendeur(Vendeur vendeur) {
        em.persist(vendeur);
    }

    public void addCoursier(Coursier coursier) {
        em.persist(coursier);
    }
    public Coursier getCoursierByUserId(int userId) {
        try {
            return em.createQuery(
                "SELECT c FROM Coursier c WHERE c.user.userId = :id", Coursier.class)
                .setParameter("id", userId)
                .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }
}