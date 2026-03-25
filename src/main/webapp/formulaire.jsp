<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Formulaire de Commande</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
            padding: 40px;
            font-family: Arial, sans-serif;
            line-height: 1.6;
        }

        .container {
            max-width: 700px;
            margin: auto;
        }

        h2 {
            text-align: center;
            font-size: 36px;
            color: #4CAF50;
            margin-bottom: 30px;
            border-bottom: 3px solid #4CAF50;
            padding-bottom: 10px;
        }

        /* Formulaire */
        form {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"], input[type="tel"], input[type="email"], textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            transition: border-color 0.3s;
        }

        input:focus, textarea:focus {
            border-color: #4CAF50;
            outline: none;
        }

        input[type="submit"] {
            background-color: #198754;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 17px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.2s;
        }

        input[type="submit"]:hover {
            background-color: #157347;
            transform: translateY(-2px);
        }

        a.btn-back {
            display: inline-block;
            margin-top: 20px;
            background-color: #ffc107;
            color: black;
            padding: 10px 25px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.2s;
        }

        a.btn-back:hover {
            background-color: #e0a800;
            transform: translateY(-2px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            input[type="submit"], a.btn-back {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Informations de Livraison</h2>

    <form action="commander" method="post">
        <div class="form-group">
            <label>Nom <span class="text-danger">*</span></label>
            <input type="text" name="nom" required>
        </div>
        <div class="form-group">
            <label>Prénom <span class="text-danger">*</span></label>
            <input type="text" name="prenom" required>
        </div>
        <div class="form-group">
            <label>Téléphone <span class="text-danger">*</span></label>
            <input type="text" name="tel" required>
        </div>
        <div class="form-group">
            <label>Adresse <span class="text-danger">*</span></label>
            <input type="text" name="adresse" required>
        </div>
        <div class="form-group text-center">
            <input type="submit" value="Enregistrer la commande">
        </div>
    </form>

    <a href="afficherPanier.jsp" class="btn-back">Retour au panier</a>
</div>

</body>
</html>
