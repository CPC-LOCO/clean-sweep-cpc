# Clean Sweep — Amstrad CPC

![Page de présentation](assets/presentation.png)

**Français** · [English](#english) · **Site du jeu / Game website : https://cpc-loco.github.io/clean-sweep-cpc/**

Adaptation pour **Amstrad CPC 464 / 6128** et **GX4000** du jeu **Clean Sweep** sorti en 1982 sur la console **Vectrex** (GCE).
Réalisation et adaptation : **Philippe MOULIN — RETROPOKE**, avec la collaboration de l'intelligence artificielle (Claude AI et ChatGPT).

| Menu | En jeu (2 joueurs, plastron) | Générique |
|---|---|---|
| ![Menu](assets/menu.png) | ![Jeu](assets/jeu.png) | ![Générique](assets/generique.png) |

## Le jeu

Des braqueurs ont fait sauter ta banque : les billets sont éparpillés dans tous les couloirs. Aux commandes de ton aspirateur, ramasse l'argent et va le vider dans le coffre au centre avant que le sac ne soit plein. Les quatre portes des coins rendent l'aspirateur surpuissant pendant quelques secondes : il peut alors aspirer les braqueurs eux-mêmes.

- Fidèle au jeu Vectrex : même labyrinthe, mêmes règles, musiques et bruitages d'origine.
- 50 images par seconde, en MODE 1 sur un écran de 256 × 256.
- Choix **avec ou sans plastron** (la couche colorée que l'on posait sur l'écran du Vectrex).
- **Mode 2 joueurs simultanés** en duel : chacun ramasse et vide son sac, et le plus gros sac peut manger l'autre et lui prendre son argent. On joue de 1 à 9 rounds, et le vainqueur s'affiche dans le menu.
- 4 commandes au choix : touches ZQSD (WASD en QWERTY), touches fléchées, joystick 1, joystick 2.
- 5 langues : français, anglais, espagnol, italien, allemand.
- Pause, générique, page de présentation.
- Fonctionne sur 464 (64 Ko) et 6128, sur disquette ou sur cassette, et sur **GX4000** (ou CPC Plus) en cartouche.

## Télécharger et lancer

Les fichiers sont dans le dossier [`release/`](release) et dans la page **Releases** du dépôt.

| Support | Fichier | Lancement |
|---|---|---|
| Disquette | `Clean Sweep (2026)(Retropoke)(M5).dsk` | `RUN"GO"` |
| Cassette | `Clean Sweep (2026)(Retropoke)(M5).cdt` | `RUN"` puis ENTRÉE (sur 6128 : taper `\|TAPE` avant) |
| Cartouche GX4000 / CPC Plus | `Clean Sweep (2026)(Retropoke)(M5)(GX4000).cpr` | Démarre seule à l'allumage |

Le chargement complet prend environ 3 min 20 sur cassette.

## Touches

| Action | Touche |
|---|---|
| Se déplacer | ZQSD, flèches ou joystick (selon le choix du menu) |
| Valider dans le menu | ESPACE ou FIRE |
| Pause | P |
| Retour au menu | ESC pendant la pause |
| Générique | C dans le menu |

Dans le menu, sur la ligne « 2 JOUEURS », gauche et droite changent le nombre de rounds.

**Sur GX4000** (deux manettes) :

| Action | Manette |
|---|---|
| Valider dans le menu | Bouton 1 |
| Pause, et générique dans le menu | Bouton 2 |
| Retour au menu | Boutons 1 et 2 ensemble |

Le joueur 1 joue avec une manette et le joueur 2 avec l'autre. Dans le menu, on peut les échanger.

## Reconstruire le jeu

Il suffit de **Python 3**, sans aucun module supplémentaire :

```
python3 build.py
```

Le script assemble le jeu, le compresse, assemble les chargeurs et fabrique la disquette et la cassette dans `release/`.

| Dossier | Contenu |
|---|---|
| `src/csweep.asm` | Le jeu en assembleur Z80 (syntaxe compatible WinAPE) |
| `src/loader_disque.asm`, `src/loader_cassette.asm` | Les chargeurs (page de présentation compressée, message d'attente, décompactage du jeu) |
| `src/cartouche_gx4000.asm` | Le démarrage de la cartouche GX4000 (la version manettes est tirée de `csweep.asm` par `tools/build_gx.py`) |
| `src/data/` | La page de présentation au format écran CPC (`.SCR`) et compressée (`.SCZ`) |
| `tools/` | Assembleur Z80, compression, fabrication des `.dsk` et `.cdt` (Python) |
| `docs/` | Notes techniques |

## Licence

Le jeu est **gratuit**. **Toute commercialisation de cette adaptation est interdite.**

- Le code et les fichiers de cette adaptation sont sous licence [Creative Commons BY-NC-SA 4.0](LICENSE) : tu peux les copier, les partager et les modifier, en citant l'auteur, sans usage commercial, et en gardant la même licence.
- Le jeu d'origine *Clean Sweep* (GCE, 1982) n'est pas dans le domaine public. Smith Engineering, détenteur des droits du Vectrex, autorise la libre diffusion des jeux Vectrex à des fins non commerciales. Cette adaptation respecte ce cadre.

*La passion se partage, elle ne se vend pas !*

---

<a name="english"></a>
## English

Conversion for **Amstrad CPC 464 / 6128** and **GX4000** of **Clean Sweep**, released in 1982 on the **Vectrex** console (GCE).
Programming and adaptation: **Philippe MOULIN — RETROPOKE**, with the help of artificial intelligence (Claude AI and ChatGPT).

Robbers blew up your bank and the money is scattered all over the corridors. Drive your vacuum cleaner, pick up the bills and empty your bag into the vault in the centre before it gets full. The four corner doors supercharge your vacuum for a few seconds, so you can suck up the robbers too.

- Faithful to the Vectrex game: same maze, same rules, original music and sound effects.
- 50 frames per second, MODE 1, 256 × 256 screen.
- With or without the **overlay**, the coloured sheet placed on the Vectrex screen.
- **2 simultaneous players** duel: each player collects and empties their own bag, and the bigger bag can eat the other player and take their money. Play 1 to 9 rounds; the winner is shown in the menu.
- 4 controls: WASD keys (ZQSD on AZERTY), arrow keys, joystick 1, joystick 2.
- 5 languages: French, English, Spanish, Italian, German.
- Runs on 464 (64 KB) and 6128 from disc or tape, and on **GX4000** (or CPC Plus) as a cartridge.

**Loading:** disc `RUN"GO"` · tape `RUN"` then ENTER (on a 6128, type `|TAPE` first) · GX4000 cartridge `.cpr` starts on its own.

**Keys:** move with WASD/ZQSD, arrows or joystick · SPACE or FIRE to select · P to pause · ESC during pause to return to the menu · C in the menu for the credits.

**GX4000 pads:** button 1 to select · button 2 to pause (credits in the menu) · buttons 1 and 2 together to return to the menu. Each player uses one pad; they can be swapped in the menu.

**Build:** `python3 build.py` (Python 3 only).

**Licence:** free game, **commercial use forbidden**. This adaptation is released under [CC BY-NC-SA 4.0](LICENSE). The original *Clean Sweep* (GCE, 1982) is not public domain; Smith Engineering allows the free, non-commercial distribution of Vectrex games, and this adaptation stays within that permission.

*Passion is meant to be shared, not sold!*
