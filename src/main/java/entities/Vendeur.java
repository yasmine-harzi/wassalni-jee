package entities;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "vendeur")
@NamedQuery(name = "Vendeur.findAll", query = "SELECT v FROM Vendeur v")
public class Vendeur implements Serializable {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int vendeurId;

    private String nomBoutique;
    private String adresseBoutique;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "userId")
    private Users user;

    public int getVendeurId() { return vendeurId; }
    public void setVendeurId(int vendeurId) { this.vendeurId = vendeurId; }
    public String getNomBoutique() { return nomBoutique; }
    public void setNomBoutique(String nomBoutique) { this.nomBoutique = nomBoutique; }
    public String getAdresseBoutique() { return adresseBoutique; }
    public void setAdresseBoutique(String adresseBoutique) { this.adresseBoutique = adresseBoutique; }
    public Users getUser() { return user; }
    public void setUser(Users user) { this.user = user; }
}