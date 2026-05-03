package entities;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "coursier")
@NamedQuery(name = "Coursier.findAll", query = "SELECT c FROM Coursier c")
public class Coursier implements Serializable {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int coursierId;

    private String vehicule;
    private int disponible;
    private String zone;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "userId")
    private Users user;

    public int getCoursierId() { return coursierId; }
    public void setCoursierId(int coursierId) { this.coursierId = coursierId; }
    public String getVehicule() { return vehicule; }
    public void setVehicule(String vehicule) { this.vehicule = vehicule; }
    public int getDisponible() { return disponible; }
    public void setDisponible(int disponible) { this.disponible = disponible; }
    public String getZone() { return zone; }
    public void setZone(String zone) { this.zone = zone; }
    public Users getUser() { return user; }
    public void setUser(Users user) { this.user = user; }
}