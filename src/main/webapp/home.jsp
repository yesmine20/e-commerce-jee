<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*" %>
<%
    // Récupérer la session existante
    String username = null;
    if(session != null){
        username = (String) session.getAttribute("username");
    }

    // Si l'utilisateur n'est pas connecté, rediriger vers login.jsp
    if(username == null){
        response.sendRedirect("login.jsp");
        return; // Arrêter l'exécution de la page
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Accueil</title>
</head>
<body>
    <h2>Bienvenue, <%= username %> !</h2>
    <p>Vous êtes connecté à votre compte.</p>
    <a href="logout.jsp">Déconnexion</a>
</body>
</html>
