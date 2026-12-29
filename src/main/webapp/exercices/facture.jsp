<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Facture - Informatique Shop</title>
</head>
<body>
    <h1>Informatique Shop</h1>

    <p>Prix d'un article : 150 DH</p>
    <p>Quantité achetée : 3</p>
    <p>Montant total des articles : <%= 150 * 3 %> DH</p>
    <p>Frais de livraison : 25 DH</p>
    <p><strong>Montant total à payer (livraison comprise) :</strong> <%= 150 * 3 + 25 %> DH</p>
</body>
</html>
