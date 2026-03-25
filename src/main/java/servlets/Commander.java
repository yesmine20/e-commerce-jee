package servlets;

import java.io.IOException;
import java.util.Vector;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import beans.Article;
import beans.Commande;

public class Commander extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
        ServletContext application = getServletContext();

        @SuppressWarnings("unchecked")
		Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");

        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String tel = request.getParameter("tel");
        String adresse = request.getParameter("adresse");

        Commande cmd = new Commande(nom, prenom, tel, adresse, panier);

        @SuppressWarnings("unchecked")
		Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");
        if (commandes == null) commandes = new Vector<>();

        commandes.add(cmd);

        application.setAttribute("commandes", commandes);

        session.removeAttribute("panier");

	    response.setStatus(HttpServletResponse.SC_NO_CONTENT);

	}

}
