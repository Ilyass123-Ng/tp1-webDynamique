<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des étudiants</title>
</head>
<body>
    <h1>Gestion des étudiants</h1>
    <h2>Ajouter un étudiant</h2>
    <form action="bonjour" method="get">
        <label for="nom">Nom :</label>
        <input id="nom" type="text" name="nom" required>
        <br><br>
        <label for="prenom">Prénom :</label>
        <input id="prenom" type="text" name="prenom" required>
        <br><br>
        <button type="submit">Envoyer</button>
    </form>
</body>
</html>
