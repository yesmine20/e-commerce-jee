<%@ page import="java.util.*" %>
<%@ page import="beans.Commande" %>
<%@ page import="beans.Article" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>


<html>
<head>
    <title>Détails de Commande</title>
<style>
/* -------------------------
   GLOBAL
--------------------------*/
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background-color: #f8f9fa;
    padding: 20px;
    line-height: 1.6;
}

/* -------------------------
   TITRES
--------------------------*/
h2 {
    color: #4CAF50;
    margin-bottom: 20px;
    border-bottom: 2px solid #4CAF50;
    padding-bottom: 8px;
}

h3 {
    margin-top: 25px;
    margin-bottom: 10px;
    color: #333;
}

/* -------------------------
   DÉTAILS CLIENT
--------------------------*/
.client-info {
    background-color: white;
    padding: 20px;
    border-radius: 8px;
    margin-bottom: 25px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    font-size: 16px;
}

.client-info p {
    margin-bottom: 10px;
}

/* -------------------------
   TABLEAU DES ARTICLES
--------------------------*/
table {
    width: 100%;
    border-collapse: collapse;
    background-color: white;
    margin: 20px 0;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0,0,0,0.1);
}

th, td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #4CAF50;
    color: white;
    font-weight: bold;
}

tr:hover {
    background-color: #f5f5f5;
}

/* -------------------------
   BOUTON RETOUR
--------------------------*/
a {
    text-decoration: none;
}

.btn-back {
    display: inline-block;
    padding: 10px 18px;
    background-color: #757575;
    color: white;
    border-radius: 5px;
    font-size: 15px;
    margin-top: 15px;
    transition: 0.3s ease;
}

.btn-back:hover {
    background-color: #5a5a5a;
}

/* -------------------------
   MESSAGE D'ERREUR
--------------------------*/
.error {
    background-color: white;
    padding: 30px;
    border-radius: 8px;
    text-align: center;
    margin-top: 20px;
    color: #d32f2f;
    font-size: 18px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

/* -------------------------
   RESPONSIVE
--------------------------*/
@media (max-width: 768px) {
    table {
        font-size: 14px;
    }
    th, td {
        padding: 10px;
    }
    .btn-back {
        width: 100%;
        text-align: center;
    }
}

    </style>

</head>
<body>

<%
    int index = -1;
    try {
        index = Integer.parseInt(request.getParameter("index"));
    } catch (Exception e) {
        out.println("<p>Index invalide.</p>");
    }

    Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");
    if (commandes != null && index >= 0 && index < commandes.size()) {
        Commande cmd = commandes.get(index);
%>

<h2>Détails de la commande</h2>

<p><b>Client :</b> <%= cmd.getNom() %> <%= cmd.getPrenom() %></p>
<p><b>Téléphone :</b> <%= cmd.getTel() %></p>
<p><b>Adresse :</b> <%= cmd.getAdresse() %></p>

<h3>Articles :</h3>

<table>
    <tr>
        <th>ID</th>
        <th>Nom</th>
        <th>Prix</th>
    </tr>

<%
        for (Article a : cmd.getAchats()) {
%>
    <tr>
        <td><%= a.getId() %></td>
        <td><%= a.getNom() %></td>
        <td><%= a.getPrix() %></td>
    </tr>
<%
        }
%>

</table>

<a href="admin.jsp">Retour</a>

<%
    } else {
%>
<p>Aucune commande trouvée.</p>
<a href="admin.jsp">Retour</a>
<%
    }
%>

</body>
</html>
