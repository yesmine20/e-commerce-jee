<%@ page import="java.util.*" %>
<%@ page import="beans.Commande" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<html>
<head>
    <title>Administration</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- Style personnalisé -->
<style>
    /* --- GLOBAL --- */
    body {
        background-color: #f8f9fa;
        padding: 40px;
        font-family: Arial, sans-serif;
        line-height: 1.6;
    }

    .container {
        max-width: 1200px;
        margin: auto;
    }

    /* --- TITRES --- */
    h2 {
        text-align: center;
        font-size: 40px;
        color: #4CAF50;
        margin-bottom: 30px;
        border-bottom: 3px solid #4CAF50;
        padding-bottom: 10px;
    }

    /* --- TABLEAUX --- */
    table {
        width: 100%;
        background-color: white;
        border-radius: 8px !important;
        overflow: hidden;
        border: none;
    }

    th {
        background-color: #212529 !important;
        color: white !important;
        font-size: 18px;
        padding: 15px;
        text-align: center;
    }

    td {
        background-color: #fafafa;
        vertical-align: middle;
        font-size: 16px;
        padding: 15px;
        text-align: center;
    }

    tr:hover td {
        background-color: #f0f0f0;
    }

    /* --- BOUTONS ADD / NAVIGATION --- */
    .btn-ajouter,
    .btn-success {
        background-color: #198754 !important;
        color: white !important;
        border-radius: 6px;
        padding: 8px 18px;
        font-size: 15px;
        transition: 0.2s;
        border: none;
    }

    .btn-ajouter:hover,
    .btn-success:hover {
        background-color: #157347 !important;
        transform: translateY(-2px);
    }

    .nav-btn,
    .btn-primary,
    .btn-next {
        padding: 10px 25px;
        font-size: 17px !important;
        border-radius: 6px;
        background-color: #198754 !important;
        color: white !important;
        border: none;
        transition: 0.2s;
    }

    .nav-btn:hover,
    .btn-primary:hover,
    .btn-next:hover {
        background-color: #157347 !important;
        transform: translateY(-2px);
    }

    .btn-panier,
    .btn-warning {
        background-color: #ffc107 !important;
        color: black !important;
        padding: 10px 25px;
        font-size: 17px !important;
        border-radius: 6px;
        border: none;
        transition: 0.2s;
    }

    .btn-panier:hover,
    .btn-warning:hover {
        background-color: #e0a800 !important;
        transform: translateY(-2px);
    }

    /* --- LIENS DANS LES TABLEAUX --- */
    .link-details {
        display: inline-block;
        padding: 6px 12px;
        font-size: 14px;
        color: #0d6efd;
        text-decoration: none;
        border-radius: 4px;
        background-color: #e7f1ff;
        transition: 0.2s;
    }

    .link-details:hover {
        background-color: #cfe2ff;
        color: #0a58ca;
        transform: translateY(-1px);
    }

    /* --- CONTENEUR DES BOUTONS --- */
    .actions-container {
        margin-top: 25px;
        display: flex;
        justify-content: center;
        gap: 15px;
    }

    /* Responsive */
    @media (max-width: 768px) {
        table {
            font-size: 14px;
        }
        th, td {
            padding: 10px;
        }
        .btn, .link-details {
            width: 100%;
            margin-bottom: 10px;
        }
        .actions-container {
            flex-direction: column;
        }
    }
</style>
</head>
<body>

<h2>Liste des Commandes</h2>

<%
    Vector<Commande> commandes = (Vector<Commande>) application.getAttribute("commandes");

    if (commandes == null || commandes.size() == 0) {
%>
        <p>Aucune commande enregistrée.</p>
<%
    } else {
%>

<table border="1">
    <tr>
        <th>Nom</th>
        <th>Prénom</th>
        <th>Téléphone</th>
        <th>Adresse</th>
        <th>Détails</th>
    </tr>

<%
        for (int i = 0; i < commandes.size(); i++) {
            Commande c = commandes.get(i);
%>

    <tr>
        <td><%= c.getNom() %></td>
        <td><%= c.getPrenom() %></td>
        <td><%= c.getTel() %></td>
        <td><%= c.getAdresse() %></td>
        <td><a class="link-details" href="detailsCommande.jsp?index=<%= i %>">Voir</a></td>
    </tr>
<%
        }
%>

</table>

<%
    }
%>

</body>
</html>
