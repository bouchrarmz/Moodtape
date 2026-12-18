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
    --  pour connaître le nombre total de morceaux.
    SELECT COUNT(*) FROM morceaux; 

     --  pour connaître la durée moyenne, en secondes puis en minutes arrondies.
     SELECT AVG(duree),AVG(duree)/60 FROM morceaux;

     --  connaître la durée du morceau le plus long et du plus court.
     SELECT MAX(duree) AS max, MIN (duree) AS min FROM morceaux;
     --   connaître le total des écoutes de la plateforme.
     SELECT SUM(nombre_ecoutes) FROM morceaux;

     --  connaître la durée totale du catalogue en minutes.
     SELECT SUM(nombre_ecoutes)/ 60 FROM morceaux;
     --  savoir combien de morceaux contient la playlist n°1.
     SELECT COUNT(*) FROM morceaux WHERE playlist_id =1;

-- Niveau 5 — Regrouper :

   --  pour connaître le nombre de morceaux par genre.
SELECT COUNT(*) , genre FROM morceaux GROUP BY genre 

   -- pour connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste , sum(nombre_ecoutes) AS total FROM morceaux GROUP BY artiste ORDER BY total DESC ;
   -- pour voir les genres qui ont au moins 3 morceaux.
   SELECT genre , COUNT(*) as genretab FROM morceaux GROUP BY genre having COUNT(*)>= 3

   -- pour connaître le nombre de morceaux de chaque playlist.
   SELECT playlist_id , COUNT(*) as nbr_playlist FROM morceaux GROUP BY playlist_id 

   -- pour voir les playlists d'au moins 5 morceaux.
   SELECT playlist_id , COUNT(*) as nbr_playlist FROM morceaux GROUP BY playlist_id having COUNT(*)>=5;


-- Bonus— bonus_jointures.sql

    --  POUR voir les morceaux avec le nom et le mood de leur playlist.
    SELECT morceaux.titre , playlists.nom_playlists  , playlists.mood FROM morceaux inner join playlists on morceaux.playlist_id=playlists.id_playlists;

   --  pour connaître la durée totale de chaque playlist, avec son nom.
   SELECT sum(morceaux.duree) as totalduree,playlists.nom_playlists FROM morceaux inner join playlists ON  morceaux.playlist_id=playlists.id_playlists GROUP BY nom_playlists ; 
   
   --  pour voir les playlists vides.
   SELECT playlists.* from playlists left  join morceaux on  morceaux.playlist_id=playlists.id_playlists WHERE   morceaux.playlist_id is null 

   --  pour connaître le nombre de morceaux par mood.
select playlists.mood  , COUNT(*) as nbr_  morceaux FROM morceaux left join playlists on  morceaux.playlist_id=playlists.id_playlists WHERE morceaux.playlist_id is  not null  GROUP BY playlists.mood 

    En tant que développeur·se, je propose un second ERD où un morceau peut être dans plusieurs playlists, expliqué dans le README.



