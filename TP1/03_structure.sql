SELECT id, nom, email, ville
FROM ventes.clients
ORDER BY id;

SELECT nom, email
FROM ventes.clients
WHERE ville = 'Bordeaux'
ORDER BY nom;

SELECT nom, prix, stock
FROM ventes.produits
ORDER BY prix DESC;

SELECT
    co.id AS numero_commande,
    cl.nom AS client,
    co.date_commande,
    co.statut
FROM ventes.commandes AS co
JOIN ventes.clients AS cl
    ON cl.id = co.client_id
ORDER BY co.id;

SELECT
    co.id AS numero_commande,
    cl.nom AS client,
    SUM(lc.quantite * lc.prix_unitaire) AS montant
FROM ventes.commandes AS co
JOIN ventes.clients AS cl
    ON cl.id = co.client_id
JOIN ventes.lignes_commande AS lc
    ON lc.commande_id = co.id
GROUP BY co.id, cl.nom
ORDER BY co.id;
