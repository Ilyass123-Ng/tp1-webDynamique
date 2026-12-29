<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Gestion des notes</title>
</head>
<body>
    <h1>Résultats des étudiants</h1>

    <%
        int[] notes = {15, 8, 12, 18, 6};
        int nbAdmis = 0;
    %>

    <ul>
        <%
            for (int note : notes) {
                String statut;
                if (note >= 10) {
                    statut = "Admis";
                    nbAdmis++;
                } else {
                    statut = "Non admis";
                }
        %>
            <li><%= note %> : <%= statut %></li>
        <%
            }
        %>
    </ul>

    <p><strong>Nombre total d'étudiants admis :</strong> <%= nbAdmis %></p>
</body>
</html>
