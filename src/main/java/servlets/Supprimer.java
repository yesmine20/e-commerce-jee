package servlets;

import java.io.IOException;
import java.util.Vector;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import beans.Article;

public class Supprimer extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		  HttpSession session = request.getSession();
	        @SuppressWarnings("unchecked")
			Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");

	        int index = Integer.parseInt(request.getParameter("index"));

	        if (panier != null && index >= 0 && index < panier.size()) {
	            panier.remove(index);
	        }

	        session.setAttribute("panier", panier);
	        response.sendRedirect("afficherPanier.jsp");
	}


}
