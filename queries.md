```sql

#prix moyen

SELECT 
    q.quartier,
    ROUND(AVG(p.prix), 2) AS prix_moyen
FROM barathon.quartier q
JOIN barathon.bar bar ON q.id_quartier = bar.id_quartier
JOIN barathon.prix p ON b.id_bar = p.id_bar
GROUP BY q.quartier
ORDER BY prix_moyen ASC;

#IPA la moins chère

SELECT 
    b.nom AS bar, 
    bi.nom AS biere, 
    p.prix, 
    p.format
FROM barathon.prix p
JOIN barathon.biere bi ON p.id_biere = bi.id_biere
JOIN barathon.bar b ON p.id_bar = b.id_bar
WHERE bi.biere_type = 'IPA'
ORDER BY p.prix ASC
LIMIT 1;

# bières dans au moins 5 bars

SELECT 
    bi.nom, 
    COUNT(DISTINCT p.id_bar) AS nb_bars
FROM barathon.biere bi
JOIN barathon.prix p ON bi.id_biere = p.id_biere
GROUP BY bi.id_biere, bi.nom
HAVING COUNT(DISTINCT p.id_bar) >= 5
ORDER BY nb_bars DESC;

# Bar sans bière à - de 6€

SELECT 
    b.nom,
    MIN(p.prix) as prix_le_plus_bas
FROM barathon.bar b
JOIN barathon.prix p ON b.id_bar = p.id_bar
GROUP BY b.nom
HAVING MIN(p.prix) >= 6.00;

# Panier moyen le moins cher 

SELECT 
    b.nom, 
    ROUND(AVG(p.prix), 2) AS panier_moyen
FROM barathon.bar b
JOIN barathon.prix p ON b.id_bar = p.id_bar
GROUP BY b.id_bar, b.nom
ORDER BY panier_moyen DESC
LIMIT 1;
```