/*Niveau 1*/
--1
SELECT*FROM livre
WHERE id_categorie = 3
AND annee_parution > 2000
ORDER BY annee_parution ASC
Limit 7;



--2
SELECT*
FROM adherent 
WHERE email LIKE 'm %'
Limit 2;


--3
SELECT*FROM emprunt
WHERE date_emprunt >= '2026-10-01'
AND date_emprunt < '2026-10-31'
ORDER BY date_emprunt ASC;


--Niveau 2
--4
SELECT e.code_barre,
 l.titre,
  c.categorie
   FROM exemplaire e	
JOIN livre l ON	e.id_livre = l.id_livre
WHERE e.etat = 'mauvais;'


--5
SELECT +++
l.titre, 
c.categorie
 FROM livre l
 JOINc categorie c 0N l.id_categorie = c.id_categorie 
WHERE l.auteur = 'Albert Camus';


--6
SELECT 
e.date_emprunt, l.titre, 
e.date_retour 
FROM emprunt e
JOIN adherent a ON e.id_adherent = a.id_adherent
JOIN exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
WHERE a.nom = 'Rasoanaivo'
  AND a.prenom = 'Lova'
ORDER BY e.date_emprunt DESC;




--7
SELECT *
FROM adherent
WHERE id_parrain = (
    SELECT id_adherent
    FROM adherent
    WHERE nom = 'Rakotomalala'
      AND prenom = 'Andrianina'
);


--8
SELECT *
FROM livre l
WHERE NOT EXISTS (
    SELECT 1
    FROM exemplaire ex
    JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
    WHERE ex.id_livre = l.id_livre
);

--Niveau 3
--9 
SELECT
a.nom,
a.prenom,
COUNT (la.id_livre) AS nombre_livres
FROM auteur a
JOIN livre_auteur la ON a.id_auteur, a.nom, a.prenom  
HAVING COUNT (la.id_livre) >= 2
ORDER BY nombre_livres DESC;


--10
SELECT 
l.titre,
COUNT(e.id_emprunt) AS nombre_emprunts
FROM livre l 
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY l.id_livre, l.titre  
ORDER BY nombre_emprunts DESC
LIMIT 5;


--11
SELECT
a.nom,
a.prenom,
COUNT (e.id_emprunt) FILTER (
  WHERE a.date_retour > e.date_retour_prevue 
) AS nombre_retards
FROM adherent adherent
LEFT JOIN emprunt e ON a.id_adherent = e.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nombre_retards DESC;


--12
SELECT
p.nom,
p.prenom,
COUNT(f.id_adherent) AS nombre_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom
ORDER BY nombre_emprunts DESC;

--13
SELECT
c.nom_categorie,
ROUND(AVG(e.date_retour - e.date_emprunt),1) AS durree_moyenne
FROM emprunt e
JOIN exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie =c.id_categorie
WHERE e.date_retour IS NOT NULL 
GROUP BY c.id_categorie, c.nom_categorie
ORDER BY c.nom_categorie;


--Niveau 4
--14
SELECT 
a.nom,
a.prenom, 
COUNT(e.id_emprunt) AS nombre_emprunts
FROM adherent a
JOIN emprunt e ON a.id_adherent = e.id_adherent
WHERE e.date_retour IS NULL
GROUP BY a.id_emprunt, a.nom, a.prenom
HAVING COUNT(e.id_emprunt) > 1;



--15
SELECT
c.nom_categorie,
COUNT (DISTINCT l.id_livre) AS nombre_livres,
COUNT(DISTINCT ex.id_exemplaire) AS nombre_exemplaires,
COUNT(e.id_emprunt) AS nombre_emprunts
FROM categorie c
LEFT JOIN livre l ON c.id_categorie = l.id_categorie
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY c.id_categorie, c.nom_categorie
ORDER BY c.nom_categorie;





