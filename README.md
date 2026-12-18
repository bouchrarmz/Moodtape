# Moodtape
# pour cree  un second ERD où un morceau peut être dans plusieurs playlists, expliqué dans le README.
Table playlists {
  id  auto_increment [primary key, not null ]
  nom varchar [not null]
   Pseudo  varachar [not null]
   mood enum ('study', 'gym', 'chill', 'road_trip ',  'party')
   Publique_ou_privée boolean [default: true ]
   Date_creation date [ default: 'current_date']
}

Table  morceaux {
  id integer [primary key]
  Titre  varchar
  Artiste varchar
   Genre timestamp
   Duree int [not null]
   Annee_sortie year
    Nombre_ecoutes int [default: 0]
    Date_ajout date 
  
}

Table playlists_morceaux {
  id_playlists int 
  id_morceux int 
}
ref : playlists_morceaux.id_playlists > morceaux.id [delete:cascade ]
ref : playlists_morceaux.id_morceux > playlists.id [delete:cascade ]


