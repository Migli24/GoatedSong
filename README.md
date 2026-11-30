# GoatedSong

Un seul son par année, de 1970 à 2025 : écoute 10 tubes, garde ton préféré, construis ta bande-son.

**Jouer :** https://migli24.github.io/SauveTonSon/

## Comment ça marche

- Chaque année, 10 titres francophones très populaires, dans des genres différents (chanson, variété, pop, rock, rap, R&B, électro, disco, reggae, afro/zouk, folk, comédie musicale).
- Clique sur une pochette pour écouter le passage le plus connu, ou sur « Tout écouter » pour enchaîner les extraits.
- Garde un seul titre par année. À la fin, tu retrouves ta bande-son par décennie et tu peux la copier.
- Filtre « Rap / Pop / R&B » pour ne voir que ces genres.

## Sons et pochettes

- Par défaut, la pochette et l'extrait de 30 s viennent du catalogue Deezer (les titres mal trouvés par la recherche ont un id imposé dans `DZFIX`).
- Les refrains choisis à la main sont listés dans `CHORUS` dans `index.html` (`"Titre|Artiste": "idYouTube@seconde"`) : ces titres sont lus depuis YouTube à partir du refrain.

## Modifier les listes

Les titres sont dans `data/fr.js` (francophone) et `data/en.js` (anglophone), une ligne par année : `Titre|Artiste|Genre;…`
Codes de genre : C chanson, V variété, P pop, R rock, H rap, S R&B/soul, E électro, D disco/funk, G reggae, Z afro/zouk, F folk, M comédie musicale, K country, B ballade, T salsa/tropical, U reggaeton.

Modes : Francophone, Anglophone, Latino (à venir), Global (mélange des listes).
