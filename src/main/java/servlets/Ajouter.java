package servlets;

import java.io.IOException;
import java.util.Vector;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import beans.Article;

@SuppressWarnings("serial")
public class Ajouter extends HttpServlet {

	@SuppressWarnings("unchecked")
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();

		Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");
		if (panier == null) {
			panier = new Vector<Article>();
		}

		int id = Integer.parseInt(request.getParameter("id"));
		String nom = request.getParameter("nom");
		double prix = Double.parseDouble(request.getParameter("prix"));

		panier.add(new Article(id, nom, prix));

		session.setAttribute("panier", panier);
		//Pas de redirection
	    response.setStatus(HttpServletResponse.SC_NO_CONTENT);

	}

}
