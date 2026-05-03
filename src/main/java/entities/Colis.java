package entities;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Date;
import java.util.List;

@Entity
@Table(name = "colis")
@NamedQueries({
    @NamedQuery(name = "Colis.findAll", query = "SELECT c FROM Colis c"),
    @NamedQuery(name = "Colis.findByVendeur", query = "SELECT c FROM Colis c WHERE c.vendeur.vendeurId = ?1"),
    @NamedQuery(name = "Colis.findByCoursier", query = "SELECT c FROM Colis c WHERE c.coursier.coursierId = ?1"),
    @NamedQuery(name = "Colis.findEnAttente", query = "SELECT c FROM Colis c WHERE c.coursier IS NULL")
})
public class Colis implements Serializable {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int colisId;

    private String reference;
    private String description;
    private double poids;

    @Enumerated(EnumType.STRING)
    private Statut statut;

    private String adresseLivraison;
    private String villeLivraison;

    @Temporal(TemporalType.TIMESTAMP)
    private Date dateCreation;

    @Temporal(TemporalType.TIMESTAMP)
    private Date dateLivraison;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "vendeurId")
    private Vendeur vendeur;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "coursierId")
    private Coursier coursier;

    public enum Statut { en_attente,pris_en_charge, en_livraison, livre, annule }

    // Getters & Setters
    public int getColisId() { return colisId; }
    public void setColisId(int colisId) { this.colisId = colisId; }
    public String getReference() { return reference; }
    public void setReference(String reference) { this.reference = reference; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getPoids() { return poids; }
    public void setPoids(double poids) { this.poids = poids; }
    public Statut getStatut() { return statut; }
    public void setStatut(Statut statut) { this.statut = statut; }
    public String getAdresseLivraison() { return adresseLivraison; }
    public void setAdresseLivraison(String adresseLivraison) { this.adresseLivraison = adresseLivraison; }
    public String getVilleLivraison() { return villeLivraison; }
    public void setVilleLivraison(String villeLivraison) { this.villeLivraison = villeLivraison; }
    public Date getDateCreation() { return dateCreation; }
    public void setDateCreation(Date dateCreation) { this.dateCreation = dateCreation; }
    public Date getDateLivraison() { return dateLivraison; }
    public void setDateLivraison(Date dateLivraison) { this.dateLivraison = dateLivraison; }
    public Vendeur getVendeur() { return vendeur; }
    public void setVendeur(Vendeur vendeur) { this.vendeur = vendeur; }
    public Coursier getCoursier() { return coursier; }
    public void setCoursier(Coursier coursier) { 
        this.coursier = coursier; 
    }
}