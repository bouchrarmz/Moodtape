-- Niveau 1 — Lire

USE moodtape ;
-- pour voir tout le catalogue.
SELECT * FROM morceaux;
SELECT * FROM playlists
 
-- pour  voir le titre et l'artiste de chaque morceau.
SELECT artiste , titre  FROM morceaux;

-- pour  voir les playlists avec leur mood.
SELECT mood FROM playlists; 

-- pour  voir les genres, sans doublon.
SELECT DISTINCT  genre FROM morceaux;


-- Niveau 2 — Filtrer

    -- pour voir les morceaux de Rap.
    SELECT * FROM morceaux WHERE genre= 'RAP'
    
    -- pour voir les morceaux d'un artiste précis.
    SELECT * FROM morceaux WHERE artiste = 'abdel hafez'

    --  pour voir les morceaux de plus de 4 minutes.
    SELECT * FROM morceaux WHERE duree > 4

    -- pour voir les morceaux sortis entre 2020 et 2024.
    SELECT * FROM morceaux WHERE  annee_sortie BETWEEN 2020 AND 2024 ;

    --   pour cherche les titres qui contiennent « Dreams ».
    SELECT * FROM morceaux WHERE titre like %'Dreams'%;

    -- pour voir le Raï, le Gnaoua et le Chaâbi en une seule requête.
    SELECT *FROM morceaux WHERE genre IN ('Gnaoua', 'Ria', 'Chaabi');

    -- voir les playlists privées au mood study.
    SELECT * FROM playlists WHERE pablique_ou_privee ='privee' OR mood= 'study' ;


-- Niveau 3 — Trier et limiter

    -- pour voir les morceaux du plus récent au plus ancien.
    SELECT * FROM morceaux ORDER BY annee_sortie  DESC ;

    --  pour voir le Top 5 des morceaux les plus écoutés.
    SELECT * FROM morceaux ORDER BY nombre_ecoutes  DESC LIMIT 5;

    -- pour voir les 3 morceaux les plus courts.
    SELECT * FROM morceaux ORDER BY  duree   ASC LIMIT 3;

    -- voir les morceaux triés par genre, puis par titre.
    SELECT * FROM morceaux ORDER BY genre , titre ;
  

    -- voir les 10 derniers morceaux ajoutés.
     SELECT * FROM morceaux ORDER BY id_morceaux DESC LIMIT 10; 
    --  Niveau 4 — Calculer

