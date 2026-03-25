package beans;

import java.util.Vector;

public class Commande {
	   private String nom;
	    private String prenom;
	    private String tel;
	    private String adresse;
	    private Vector<Article> achats;
	public Commande(String nom, String prenom, String tel, String adresse, Vector<Article> achats) {
		this.nom = nom;
        this.prenom = prenom;
        this.tel = tel;
        this.adresse = adresse;
        this.achats = achats;	}
	public String getNom() {
		return nom;
	}
	public void setNom(String nom) {
		this.nom = nom;
	}
	public String getPrenom() {
		return prenom;
	}
	public void setPrenom(String prenom) {
		this.prenom = prenom;
	}
	public String getTel() {
		return tel;
	}
	public void setTel(String tel) {
		this.tel = tel;
	}
	public String getAdresse() {
		return adresse;
	}
	public void setAdresse(String adresse) {
		this.adresse = adresse;
	}
	public Vector<Article> getAchats() {
		return achats;
	}
	public void setAchats(Vector<Article> achats) {
		this.achats = achats;
	}
	

}
