<%@ page import="java.util.*"%>
<%@ page import="beans.Article"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<html>
<head>
<title>Panier</title>
<head>
<title>Mon Panier</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.min.css"
	rel="stylesheet">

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
	background-color: white;
	border-radius: 12px;
	padding: 30px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
}

/* --- TITRES --- */
h2 {
	text-align: center;
	font-size: 36px;
	color: #4CAF50;
	margin-bottom: 30px;
	border-bottom: 3px solid #4CAF50;
	padding-bottom: 15px;
	font-weight: bold;
}

/* --- TABLEAU PANIER --- */
table {
	width: 100%;
	background-color: white;
	border-radius: 10px !important;
	overflow: hidden;
	border: none;
	box-shadow: 0 3px 15px rgba(0, 0, 0, 0.05);
}

th {
	background-color: #212529 !important;
	color: white !important;
	font-size: 18px;
	padding: 18px;
	text-align: center;
	font-weight: 600;
}

td {
	background-color: #fafafa;
	vertical-align: middle;
	font-size: 16px;
	padding: 16px;
	text-align: center;
}

tr:hover td {
	background-color: #f0f0f0;
	transition: background-color 0.2s;
}

/* --- BOUTONS --- */
.btn-commander {
	padding: 10px 25px;
        font-size: 17px !important;
        border-radius: 6px;
        background-color: #198754 !important;
        color: white !important;
        border: none;
        transition: 0.2s;
}

.btn-commander:hover {
	 background-color: #157347 !important;
        transform: translateY(-2px);
}

.btn-retour {
	display: inline-block;
            margin-top: 20px;
            background-color: #ffc107;
            color: black;
            padding: 10px 25px;
            border-radius: 6px;
            text-decoration: none;
            transition: 0.2s;
}

.btn-retour:hover {
	background-color: #5a6268 !important;
	transform: translateY(-3px);
	box-shadow: 0 5px 15px rgba(108, 117, 125, 0.3);
}

.btn-supprimer {
	background-color: #198754 !important;
	color: white !important;
	border-radius: 6px;
	padding: 8px 18px;
	font-size: 15px;
	transition: 0.2s;
	border: none;
}

.btn-supprimer:hover {
	background-color: #c82333 !important;
	transform: translateY(-2px);
	box-shadow: 0 3px 10px rgba(220, 53, 69, 0.3);
}

/* --- PANIER VIDE --- */
.empty-panier {
	text-align: center;
	padding: 60px 30px;
	background-color: #f8f9fa;
	border-radius: 10px;
	margin: 30px 0;
	border: 2px dashed #dee2e6;
}

.empty-icon {
	font-size: 70px;
	color: #adb5bd;
	margin-bottom: 20px;
}

.empty-title {
	font-size: 28px;
	color: #6c757d;
	margin-bottom: 15px;
	font-weight: 600;
}

.empty-text {
	font-size: 18px;
	color: #868e96;
	margin-bottom: 25px;
}

/* --- SOUS-TOTAL --- */
.subtotal {
	background-color: #f8f9fa;
	padding: 20px;
	border-radius: 10px;
	margin: 30px 0;
	border-left: 4px solid #4CAF50;
}

.subtotal-title {
	font-size: 22px;
	color: #495057;
	font-weight: 600;
}

.subtotal-amount {
	font-size: 28px;
	color: #198754;
	font-weight: bold;
}

/* --- CONTENEUR BOUTONS --- */
.actions-container {
	display: flex;
	justify-content: center;
	gap: 20px;
	margin-top: 40px;
	flex-wrap: wrap;
}

/* --- EN-TÊTE --- */
.page-header {
	text-align: center;
	margin-bottom: 40px;
}

.page-title {
	font-size: 42px;
	color: #4CAF50;
	font-weight: 800;
	margin-bottom: 10px;
}

.page-subtitle {
	font-size: 18px;
	color: #6c757d;
	margin-bottom: 20px;
}

/* Responsive */
@media ( max-width : 768px) {
	body {
		padding: 20px;
	}
	.container {
		padding: 20px;
	}
	table {
		font-size: 14px;
	}
	th, td {
		padding: 12px 8px;
	}
	.actions-container {
		flex-direction: column;
		gap: 15px;
	}
	.btn-commander, .btn-retour {
		width: 100%;
		text-align: center;
	}
	.page-title {
		font-size: 32px;
	}
}
</style>
</head>
<body>

	<h2>Votre Panier</h2>

	<%
	Vector<Article> panier = (Vector<Article>) session.getAttribute("panier");

	if (panier == null || panier.size() == 0) {
	%>
	<p>Votre panier est vide.</p>
	<a class="btn btn-commander" href="catalogue1.jsp">Retour au catalogue</a>
	<%
	} else {
	%>

	<table border="1">
		<tr>
			<th>ID</th>
			<th>Nom</th>
			<th>Prix</th>
			<th>Action</th>
		</tr>

		<%
		for (int i = 0; i < panier.size(); i++) {
			Article a = panier.get(i);
		%>
		<tr>
			<td><%=a.getId()%></td>
			<td><%=a.getNom()%></td>
			<td><%=a.getPrix()%></td>
			<td><a class="btn btn-supprimer" href="supprimer?index=<%=i%>">Supprimer</a></td>
		</tr>
		<%
		}
		%>

	</table>

	<br>
	<a class="btn btn-commander" href="formulaire.jsp">Commander</a>
	<br>
	<br>
	<a class="btn btn-retour"href="catalogue1.jsp">Retour au catalogue</a>

	<%
	}
	%>

</body>
</html>
