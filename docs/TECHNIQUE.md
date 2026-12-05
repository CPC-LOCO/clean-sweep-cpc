# Notes techniques

Comment l'adaptation est construite, pour ceux qui veulent lire ou modifier le code.

## Écran
- MODE 1, registres CRTC R1 = 32, R2 = 42, R6 = 32, R7 = 34, R12 = &30 : écran de 256 × 256 en &C000, soit 64 octets par ligne.
- Adresse d'une ligne : `&C000 + (Y and 7) × &800 + (Y / 8) × 64`, avec la table `getline`.
- **Deux plans dans chaque octet :**
  - plan A (bits 7–4) = décor fixe (stylo 1) ;
  - plan B (bits 3–0) = tout ce qui bouge (stylo 2) ;
  - stylo 3 = un sprite sur le décor.
- Effacer un sprite revient à remettre le plan B à zéro, sans jamais redessiner le décor. C'est ce qui rend l'affichage rapide, et c'est aussi pourquoi les deux joueurs ont la même couleur.
- **Affichage par composition :** pour chaque objet qui change, la zone redessinée réunit l'ancien et le nouveau rectangle (fusionnée avec les objets voisins), composée dans un tampon en &A000 puis recopiée à l'écran.
  - Un objet seul est écrit directement (`(écran and &F0) or sprite`).
  - Il n'y a pas de double tampon de 16 Ko.
- La logique tourne à 50 Hz, avec rattrapage jusqu'à 4 pas si l'affichage prend du retard.

## Son
- Le moteur de musique du BIOS Vectrex (routine F687) et les bruitages de la cartouche (routine 0104) sont portés en Z80.
- Les périodes sont multipliées par 2/3, car le circuit son du Vectrex tourne à 1,5 MHz et celui du CPC à 1 MHz.
- Copie des registres du circuit son en mémoire, envoyée par `snd_out` (registres modifiés seulement).
- En jeu, le son avance dans la boucle principale. Dans le menu, l'intro et le générique, il avance dans l'interruption de la VBL, pour garder sa cadence pendant les redessins lents.
- `ppi_busy` empêche l'interruption d'écrire au circuit son pendant une lecture du clavier : les deux passent par le même PPI.

## Deux joueurs
- Le joueur 2 est l'objet 5. Le contexte de chaque joueur (sac, score, clignotement…) est échangé par `ctx_set`.
- Le plus gros sac mange l'autre et prend son contenu.
- La victime clignote sur place, disparaît, puis repart seule de son point de départ avec 2 secondes de protection (`pl_kill`, `rs_tick`). Le reste du jeu continue sans pause.
- Le nombre de rounds (`nround`, 1 à 9) se choisit dans le menu. À la fin, le vainqueur et son score s'affichent dans le cadre du score.

## Menu
- Le haut (trophée et titre) est une image compressée en RLE. Les cadres sont tracés par une routine.
- Les couleurs changent par bandes, sous interruption : l'interruption tombe toutes les 52 lignes, attend la ligne voulue et change les stylos 1 à 3 (`isr`, table `rt_ram`).
- Les textes sont dans 5 langues (`txt_tab`, indice = numéro × 5 + langue).

## Plastron
- Couleurs vertes, coffre en jaune. Le centre du coffre est tramé (un point sur deux) grâce au masque `PMASK`, restauré après chaque zone redessinée.

## Chargement
- Le chargeur passe en MODE 0, pose la palette de la page de présentation et affiche « LOADING... ».
- Il charge la page compressée `CSWEEP.SCZ` en &4000 et la décompacte dans l'écran.
- Il charge le jeu compressé `CSWGAME.BIZ` et le décompacte sur place vers &1000. L'adresse de chargement est calculée par `build.py` pour que l'écriture ne rattrape jamais la lecture.
- Le jeu reste en MODE 0 pendant la fabrication des sprites, pour que la page reste propre, puis passe en MODE 1.
- **Compression** (`tools/lzc.py`), format à décodage très court :
  - `0xxxxxxx` : x+1 octets littéraux ;
  - `10xxxxxx d` : copie de x+2 octets, à la distance d+1 ;
  - `11xxxxxx dd` : copie de x+3 octets, à une distance sur 16 bits ;
  - `FF` : fin.
- **Disquette :** les vrais fichiers sont cachés (attribut système) et seul `GO.BAS` (`10 RUN"CSWEEP"`) apparaît dans le CAT.
- **Cassette (CDT) :** format standard du CPC à 2000 bauds, blocs de 2 Ko, avec 3 secondes de silence après chaque bloc, le temps que le moteur redémarre.

## Cartouche GX4000
- Fichier `.cpr` (RIFF « AMS! », un bloc `cbNN` de 16 Ko par page), fabriqué par `tools/mkcpr.py` :
  - page 0 : le démarrage (`src/cartouche_gx4000.asm`) ;
  - page 1 : la page de présentation brute ;
  - pages 2 et 3 : le jeu, non compressé.
- La console n'a pas de système, alors le démarrage règle tout :
  - la ROM haute est coupée, le PPI et le son sont initialisés, les 16 registres du CRTC sont posés ;
  - la palette MODE 0 de la page est mise en couleurs matérielles ;
  - la page 1 est recopiée dans l'écran (ROM haute en &C000, lue dans la cartouche, écrite en mémoire vive) ;
  - les pages 2 et 3 sont recopiées en &1000 ;
  - la page reste affichée 4 secondes ou jusqu'à un bouton ;
  - un petit relais en &BF00 coupe la ROM basse puis saute en &1000.
- La version manettes (`tools/build_gx.py`) :
  - lit les manettes 1 (ligne 9) et 2 (ligne 6) ;
  - bouton 1 (bit 5) = valider ;
  - bouton 2 (bit 4) = pause et générique ;
  - les deux boutons ensemble = retour au menu ;
  - le menu ne propose que les deux manettes, et la ligne d'un joueur les échange.

## Mémoire
- Le code va de &1000 à &6806. Les sprites sont fabriqués au démarrage, juste après le code.
- Il reste environ 11 Ko libres. Le jeu tient dans les 64 Ko du 464.

## Règles d'écriture des sources (WinAPE)
- Étiquettes en colonne 1, sans deux-points, jamais en double.
- Commentaires sans point, sans deux-points et sans accents.
