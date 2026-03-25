<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogue - Page 2</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

    <!-- STYLE IDENTIQUE À LA 1ÈRE PAGE -->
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

    /* --- CONTENEUR DES BOUTONS --- */
    .actions-container {
        margin-top: 25px;
        display: flex;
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
        .btn {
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

<div class="container">

    <h2>Catalogue</h2>

    <table class="table table-bordered text-center">
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Prix</th>
            <th>Action</th>
        </tr>

        <tr>
            <td>3</td>
            <td>Article C</td>
            <td><strong>30.0 TD</strong></td>
            <td>
                <a class="btn btn-ajouter" href="ajouter?id=3&nom=Article C&prix=30.0">
                    <i class="bi bi-cart-plus"></i> Ajouter
                </a>
            </td>
        </tr>

        <tr>
            <td>4</td>
            <td>Article D</td>
            <td><strong>40.0 TD</strong></td>
            <td>
                <a class="btn btn-ajouter" href="ajouter?id=4&nom=Article D&prix=40.0">
                    <i class="bi bi-cart-plus"></i> Ajouter
                </a>
            </td>
        </tr>
    </table>

    <div class="actions-container">
        <a href="catalogue1.jsp" class="nav-btn btn-next">
            <i class="bi bi-arrow-left-circle"></i> Précédent
        </a>

        <a href="afficherPanier.jsp" class="nav-btn btn-panier">
            <i class="bi bi-basket"></i> Afficher Panier
        </a>
    </div>

</div>

</body>
</html>
