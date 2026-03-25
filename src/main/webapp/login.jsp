<%
    // Récupération du formulaire
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    if (user != null && pass != null) {
        if (user.equals("admin") && pass.equals("123")) {
            response.sendRedirect("admin.jsp");   // REDIRECTION vers la page admin
            return;
        } else {
            request.setAttribute("error", "Identifiants incorrects !");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Admin</title>
</head>
<body>

<h2>Connexion Admin</h2>

<form method="post">
    <input type="text" name="username" placeholder="Nom d'utilisateur" required><br><br>
    <input type="password" name="password" placeholder="Mot de passe" required><br><br>

    <button type="submit">Se connecter</button>
</form>

<p style="color:red;">
    <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
</p>

</body>
</html>
