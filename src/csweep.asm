; ============================================================
; CLEAN SWEEP CPC - ETAPE 27
; 27  sons du menu  bruitage 7 tic aigu pour se deplacer
;     bruitage 8 toc plus grave pour changer une valeur  une seule voie
;     menu  intro et generique  son entretenu par l interruption de la VBL
;     pour garder sa cadence pendant les redessins lents
; ETAPE 26
; 26  a deux joueurs  un joueur mange  par l autre ou par un fantome
;     clignote et disparait  puis repart seul de son point de depart
;     sac vide  2 secondes de protection en clignotant
;     le reste du jeu continue sans gel ni remise a zero
;     seul  la mort d origine est gardee
; ETAPE 25
; 25  apres un duel  le cadre du score montre le vainqueur entre 2 coupes
;     et son score  jusqu au depart de la partie suivante
; ETAPE 24
; 24  a deux joueurs  nombre de manches de 1 a 9 sur la ligne 2 JOUEURS
;     gauche et droite changent le nombre  feu repasse a 1 joueur
; ETAPE 23
; 23  generique  phrase finale sur l IA  le sucre et le sel
;     page de presentation avec les textes redessines
; ETAPE 22
; 22  page de presentation en MODE 0  16 couleurs
;     le jeu reste en MODE 0 pendant la fabrication des sprites
;     pour que la page reste propre  puis passe en MODE 1
; ETAPE 21
; 21  generique de fin  touche C dans le menu
;     le haut du menu reste  le texte monte dans un grand cadre
;     blanc  et jaune pour les lignes a faire ressortir  5 langues
;     ESPACE  FIRE  ESC ou C pour revenir au menu  sinon retour a la fin
; ETAPE 20
; 20  4 commandes separees  ZQSD  fleches  joystick 1  joystick 2
;     menu  JOUEUR 1 et JOUEUR 2 choisissent chacun la leur
;     le joueur 2 ne peut pas prendre celle du joueur 1  absent a 1 joueur
;     seul  les 4 commandes marchent
;     aide sur 3 lignes  cadre du menu sur toute la largeur  signes + et =
; ETAPE 19
; 19  les couleurs du menu changent sous interruption
;     l interruption tombe toutes les 52 lignes  elle attend la ligne voulue
;     puis change les stylos  un redessin lent ne casse plus les bandes
; ETAPE 18
; 18  menu habille d apres la maquette de l utilisateur
;     haut  trophee  bandes  titre  lauriers  image 256 x 80 compressee
;     cadres  octogones traces par routine
;     couleurs par bandes  la palette change a des lignes vides
;     pendant le menu le programme suit le faisceau sans interruption
; ETAPE 17
; 17  5 langues  francais anglais espagnol italien allemand
;     texte = table + (numero x 5 + langue) x 2  sans accents
; ETAPE 16
; 16  plastron en option  stylos 1 et 2 verts  stylo 3 jaune
;     rectangle du coffre trame en jaune  un point sur deux une ligne sur deux
;     murs du coffre en jaune  plan B du rectangle remis apres chaque zone
;     cadre dans les marges  1 et 2 en haut  CLEAN SWEEP en bas
;     manche affichee en bas a gauche avec le plastron
; ETAPE 15
; 15  mode 2 joueurs en competition dans le meme labyrinthe
;     chacun son sac  son score  ses vies  ses depots
;     celui qui prend une porte de coin peut seul manger les fantomes
;     le plus gros sac mange le plus petit et recupere ses billets
;     le joueur mange perd une vie  sacs egaux  rien
;     2 secondes de protection apres chaque depart
;     3 commandes  clavier  fleches ou ZQSD  joystick 1  joystick 2
;     seul  les 3 marchent  a deux  le joueur 1 choisit la sienne
;     et le joueur 2 prend les 2 autres  ZQSD en AZERTY  WASD en QWERTY
;     les deux aspirateurs se ressemblent  a chacun de suivre le sien
;     pas de vies a deux  11 manches  le plus de points gagne
;     un mort perd seulement son sac et repart
;     joueur 1 part de la gauche  joueur 2 de la droite
;     variables du joueur en cours echangees avec une copie  ctx_set
; ETAPE 14
; 14  la cartouche range X en C84B C84C  copie des registres 1 et 0
;     donc voie A = X et voie B = 2 X  le moteur et le comptage du depot
;     qui n ouvrent que la voie A sont bien audibles  verifie sur un
;     enregistrement du vrai jeu  moteur de 2000 a 320 Hz environ
; ETAPE 13
; 13  introduction comme le Vectrex  routine F000 du BIOS
;     son d allumage  musique FD0D  ecran noir
;     puis CLEAN SWEEP et copyright GCE 1982 avec la musique FE76
;     annoncee dans l en tete de la cartouche  au moins 125 images
;     feu pour passer directement au menu
; ETAPE 12
; 12  menu  jouer  langue francais ou anglais  meilleur score
;     pause avec P  ESC pendant la pause pour revenir au menu
;     fin de partie  FIN ou END comme l original puis retour au menu
;     l ecran de chargement reste affiche pendant la fabrication des sprites
;     police 8 x 8 maison  textes en simple et double taille
; ETAPE 11
; 11  son sur l AY  moteur de musique du BIOS Vectrex reproduit
;     musiques du BIOS  depart de partie  apres une mort  nouvelle manche
;     vie en plus a 10000 points
;     bruitages de la cartouche  routine 0104  billet  sac qui grossit
;     mort  fantome aspire  depot au coffre
;     periodes converties de 1 virgule 5 MHz vers 1 MHz  x 2 sur 3
; ETAPE 10
; 10  plus de course au faisceau  chaque zone qui change est composee
;     dans un petit tampon  decor plus tous les sprites qui la touchent
;     puis recopiee d un seul coup a l ecran  aucun sprite efface visible
;     logique toujours a 50 Hz  affichage toutes les FPSDIV images
;     si l affichage prend du retard la logique rattrape  vitesse constante
; ETAPE 09
; 09  un seul ecran  chaque sprite est efface puis redessine aussitot
;     interruption du Gate Array toutes les 52 lignes  comptee en &0038
;     chaque sprite est dessine une fois que le faisceau l a depasse
;     bandes  lignes 66 118 170 222  puis apres la VBL pour le bas
;     trace des points du moteur vectoriel par la pile
;     score  seuls les chiffres qui changent sont redessines
; ETAPE 08
; 08  decor sur le plan A  stylos 0 et 1  sprites sur le plan B  stylos 2 et 3
;     effacer un sprite = remettre le plan B a zero  plus de copie du decor
;     sprites fabriques au demarrage par le moteur vectoriel
;     2 directions en memoire  droite et bas  gauche et haut par miroir
;     tables de position calculees au demarrage
; ETAPE 07B
; 07B  aspirateur visible et fige qui grossit pendant l aspiration
;      fantomes figes et visibles pendant la mort  2 objets vectoriels
; ETAPE 07
; 07  moteur vectoriel pour les animations a l echelle exacte
;     fantome aspire qui retrecit puis aspirateur qui reprend sa taille
;     sac qui retrecit a la mort et au depot au coffre
; ETAPE 06
; Affichage optimise
;   copie propre du decor en &8000  64 octets par ligne
;   effacement d un sprite par recopie du decor  plus de XOR
;   dessin par OU  le stylo 3 recouvre billets et murs
;   calculs d affichage prepares a la fin de l image precedente
;   dessin trie de haut en bas juste apres la VBL
; Code en &1000  variables et tables en &0100 a &0FFF
; Les 4 fantomes et le deroulement complet d une partie
; Logique reprise de la ROM Vectrex
;   fantomes  entree par les 4 ouvertures  routines 0310 et 058E
;   intelligence  routine 0C05  preferences  hasard  pas de demi tour
;   collisions  routine 0372  point avant dans une petite boite
;   mode puissance  fantomes ralentis qui fuient  manges 100 a 800
;   mort  le sac retrecit  5 essais en tout
;   depot au coffre  20 points par billet  ramassage 10 points
;   fin de manche  tous les billets ramasses
; Simplifications  musique et sons absents  aspiration du fantome
;   remplacee par un clignotement
; ============================================================


; ============================================================
; Variables en memoire basse  hors du binaire
; ============================================================
OBJ_SIZE equ 44
OX       equ 0                 ; X sur 2 octets  bas puis haut
OXH      equ 1
OY       equ 2
OYH      equ 3
OVX      equ 4
OVY      equ 6
OCOL     equ 8
OPOS     equ 9
ONODE    equ 10
ODIR     equ 11
OLAST    equ 12
OALW     equ 13
OREV     equ 14
OST      equ 15                ; fantome  0 absent 1 attente 2 entree FF actif
OTIM     equ 16
OPREF    equ 18
OSTART   equ 22
OVIS     equ 24
OISG     equ 25
OLOGIC   equ 26                ; les 26 premiers octets servent a la logique
OEON     equ 26                ; affichage  rectangle dessine a l image d avant
OEBX     equ 27
OEY      equ 28
OEW      equ 29
OEH      equ 30
ONON     equ 31                ; affichage  sprite prepare pour l image suivante
ONPTR    equ 32
ONBX     equ 34
ONY      equ 35
ONW      equ 36
ONH      equ 37
ONADJ    equ 38                ; correction du pointeur en fin de ligne
ONHM     equ 40                ; 1 = miroir horizontal
OEPTR    equ 41                ; adresse du dessin precedent
OEHM     equ 43                ; miroir du dessin precedent

cur      equ &0300             ; 42 octets             ; objet en cours de traitement
cur_x    equ cur+OX
cur_xh   equ cur+OXH
cur_y    equ cur+OY
cur_yh   equ cur+OYH
cur_vx   equ cur+OVX
cur_vy   equ cur+OVY
cur_col  equ cur+OCOL
cur_pos  equ cur+OPOS
cur_node equ cur+ONODE
cur_dir  equ cur+ODIR
cur_last equ cur+OLAST
cur_alw  equ cur+OALW
cur_rev  equ cur+OREV
cur_st   equ cur+OST
cur_tim  equ cur+OTIM
cur_pref equ cur+OPREF
cur_start equ cur+OSTART
cur_vis  equ cur+OVIS
cur_isg  equ cur+OISG
cur_non  equ cur+ONON
cur_nptr equ cur+ONPTR
cur_nbx  equ cur+ONBX
cur_ny   equ cur+ONY
cur_nw   equ cur+ONW
cur_nh   equ cur+ONH
cur_nadj equ cur+ONADJ
cur_nhm  equ cur+ONHM
obj0     equ &0340             ; 5 objets de 41 octets             ; joueur
obj1     equ obj0+OBJ_SIZE     ; fantomes 1 a 4
money_grid equ &0600           ; 247 octets

V        equ &0500
cur_rec  equ V+0
in_ac    equ V+2
in_ad    equ V+3
f_c7     equ V+4
f_cb     equ V+5
doors    equ V+6
al_res   equ V+7
state    equ V+8
p_timer  equ V+9
p_blink  equ V+11
m_cnt    equ V+12
m_scale  equ V+13
remaining equ V+14
frame_cnt equ V+15
p_vis    equ V+16
p_form   equ V+17
slow     equ V+18
flee     equ V+19
tgt_x    equ V+20
tgt_y    equ V+21
eat_cnt  equ V+22
eat_rec  equ V+23
s_timer  equ V+25
s_reload equ V+27
lives    equ V+29
level    equ V+30
thr_ptr  equ V+31
pw_len   equ V+33
gh_gap   equ V+35
aggr     equ V+37
seed     equ V+38
want     equ V+39
alw_now  equ V+40
gp_rec   equ V+41
gp_tab   equ V+43
gp_delay equ V+45
h_ax     equ V+47
h_ay     equ V+48
h_px     equ V+49
h_py     equ V+50
h_vx     equ V+51
h_vy     equ V+52
score_dirty equ V+53
score    equ V+54              ; 6 chiffres
r_bx     equ V+60
r_y      equ V+61
r_w      equ V+62
r_h      equ V+63
d_px     equ V+64
ord      equ V+66              ; 5 pointeurs d objets tries par Y
dyn_rec  equ V+76              ; emplacement 0  fantome aspire
dyn_shape equ V+78
dyn_scale equ V+79
dyn_rec1 equ V+114             ; emplacement 1  aspirateur
dyn_shape1 equ V+116
dyn_scale1 equ V+117
dyn_frz1 equ V+118             ; 1 = animation figee
v_frz    equ V+119
v_buf    equ V+120
v_cache  equ V+122             ; pointeur vers le cache de l emplacement
cache0   equ V+124             ; 6 octets de cle puis 4 octets de rectangle
cache1   equ V+134
rast_done equ V+144            ; un seul trace vectoriel par image
r_adj    equ V+145
g_dst    equ V+147
g_tab    equ V+149
g_list   equ V+151
g_shape  equ V+153
gn_scale equ V+154
g_sd     equ V+155
g_fr     equ V+156
g_w      equ V+157
g_wb     equ V+158
g_h      equ V+159
g_size   equ V+160
g_k      equ V+161
g_base   equ V+162
g_t      equ V+164
c_set    equ V+166
c_sdir   equ V+167
c_hm     equ V+168
c_vm     equ V+169
c_px     equ V+170
c_blk    equ V+171
c_s      equ V+173
g_ent    equ V+194
v_st4    equ V+196
MULT     equ V+200             ; 17 produits  (0 a 16) x 4 x facteur
v_lfac   equ V+234             ; facteur de la table en place
sp_save  equ V+176
shown    equ V+178             ; 6 chiffres affiches
PIX3     equ &00F0             ; plan B pour le pixel 0 1 2 3  table alignee
vbl_cnt  equ V+190             ; VBL comptees par l interruption
steps    equ V+191             ; pas de logique a faire
disp_cnt equ V+192             ; compteur d affichages
in_big   equ V+193
rg_x1    equ V+236             ; zone en cours  octets et lignes inclus
rg_y1    equ V+237
rg_x2    equ V+238
rg_y2    equ V+239
rg_w     equ V+240
rg_h     equ V+241
rg_m     equ V+242             ; objets de la zone  un bit par objet
asg_m    equ V+243             ; objets deja traites
grow     equ V+244
big_m    equ V+245
br_obj   equ V+246
br_rt    equ V+248
cp_obj   equ V+250
fo_fl    equ &9F40             ; objet seul  drapeaux  nouveau et ancien rectangle
fo_n     equ &9F41
fo_e     equ &9F45
fb       equ &9F49             ; bande a effacer
RT       equ &9F00             ; 6 x 9 octets  drapeaux  rectangle nouveau  rectangle ancien
NOBJ     equ 6                 ; joueur 1  4 fantomes  joueur 2
obj5     equ obj0+5*OBJ_SIZE   ; joueur 2 en &041C
pl_obj   equ &0448             ; objet du joueur en cours  dans le contexte
cur_pl   equ &044A             ; joueur dont les variables sont en place
nplay    equ &044B             ; 1 ou 2 joueurs
alive    equ &044C             ; bit 0 joueur 1  bit 1 joueur 2 encore en jeu
rstbag   equ &044D             ; sac a vider au prochain depart
prot     equ &044E             ; 2 octets  protection apres le depart
pw_own   equ &0450             ; joueur en mode puissance
act_pl   equ &0451             ; joueur qui depose ou qui meurt
ctrl     equ &0452             ; commande du joueur 1  0 clavier  1 joystick 1  2 joystick 2
ai_d0    equ &0453
pv_s0    equ &0454
pv_c0    equ &0455
dv_k     equ &0456
dv_j1    equ &0457
dv_j2    equ &0458
dv_row   equ &0480             ; 6 lignes du clavier
NMATCH   equ 11                ; ancien nombre fixe  remplace par nround
plast    equ &0459             ; plastron  0 non  1 oui
ut_y     equ &045B             ; ligne en cours du decompresseur
fr_x1    equ &045C             ; cadre  X1 Y1 X2 Y2 coupe stylo
fr_y1    equ &045D
fr_x2    equ &045E
fr_y2    equ &045F
fr_c     equ &047C
fr_p     equ &047D
dv_a     equ &047E             ; fleches  8 haut 4 bas 2 gauche 1 droite
ctrl2    equ &047F             ; commande du joueur 2  0 a 3
rt_ram   equ &9E40             ; bandes de couleurs du menu  8 x 4 octets puis 255
lv_x     equ &045A             ; colonne de la manche en bas
PMASK    equ &9C00             ; plan B du rectangle  7 x 79 octets
PX1      equ 29                ; rectangle du coffre  octets 29 a 35
PX2      equ 35
PY1      equ 92                ; lignes 92 a 170
PY2      equ 170
C2L      equ 3                 ; colonne de depart du joueur 1 a deux
C2R      equ 11                ; colonne de depart du joueur 2 a deux
CTXB     equ &0460             ; copie du contexte de l autre joueur  32 octets
BUF      equ &A000             ; tampon de composition 32 octets x 128 lignes
FPSDIV   equ 1                 ; 1 = affichage 50 images par seconde  2 = 25
RMASK    equ 2-FPSDIV          ; trace vectoriel une fois sur deux en 50 images par seconde
MAXSTEP  equ 4                 ; rattrapage maximum de la logique
SND      equ &04A0             ; variables du son  62 octets
sh       equ SND               ; copie des 14 registres de l AY
sh_last  equ SND+14            ; derniere valeur envoyee
SH6      equ SND+6
m_flag   equ SND+28            ; musique  0 arretee  &80 en cours
m_ch     equ SND+29            ; voie en cours
m_dur    equ SND+30
m_adsr   equ SND+31
m_tw     equ SND+33
m_ptr    equ SND+35
m_twc    equ SND+37            ; vibrato  compteur et valeur par voie
m_env    equ SND+43            ; position dans l enveloppe par voie
m_base   equ SND+46            ; periode de base par voie
fx_req   equ SND+52            ; bruitage demande  1 a 6
fx_cur   equ SND+53
fx_t     equ SND+54
fx_x     equ SND+55
hum_ph   equ SND+58
mus_req  equ SND+59            ; musique demandee  2 a 5
mus_next equ SND+60            ; musique du prochain depart
bonus    equ SND+61            ; vie en plus deja donnee
g_scale  equ V+80
p_scale  equ V+81
eat_phase equ V+82
v_n      equ V+83
v_minx   equ V+84
v_maxx   equ V+85
v_miny   equ V+86
v_maxy   equ V+87
v_ptr    equ V+88
v_fac    equ V+90
v_px     equ V+91
v_py     equ V+93
v_cx     equ V+95
v_cy     equ V+96
v_shape  equ V+97
v_dir    equ V+98
v_frame  equ V+99
v_scale  equ V+100
v_cnt    equ V+101
v_ybase  equ V+102
v_xbase  equ V+104
v_step   equ V+106
v_i      equ V+107
v_vy     equ V+108
v_vx     equ V+109
v_dx     equ V+110
v_dy     equ V+112
PTS      equ &0700             ; points du moteur vectoriel  emplacement 0
PTS1     equ &0880             ; emplacement 1
REV      equ &0A00             ; miroir des octets
SPR_PTRS equ &0B00             ; 56 pointeurs de sprites
XTAB0    equ &0C00             ; tables position vers pixel
XTAB1    equ &0D00
YTAB0    equ &0E00
YTAB1    equ &0F00

S_START  equ 0
S_NORMAL equ 1
S_POWER  equ 2
S_EAT    equ 3
S_DEATH  equ 4
S_DEP1   equ 5
S_DEP2   equ 6
S_LCLR   equ 7
S_OVER   equ 8
S_MENU   equ 9
S_INTRO  equ 10
S_CRED   equ 11
i_phase  equ UI+36
i_cnt    equ UI+37
UI       equ &9F50             ; variables du menu
kbd      equ UI                ; 10 lignes du clavier
kbits    equ UI+10             ; 0 haut 1 bas 2 gauche 3 droite 4 feu 5 P 6 ESC
kprev    equ UI+11
kedge    equ UI+12             ; touches nouvellement enfoncees
lang     equ UI+13             ; 0 francais  1 anglais
m_sel    equ UI+14
txt_mask equ UI+15             ; &F0 stylo 1  &0F stylo 2  &FF stylo 3
pc_g     equ UI+16
hisc     equ UI+18             ; meilleur score  6 chiffres
numbuf   equ UI+24             ; 7 octets
big_buf  equ UI+32             ; 4 octets

TBL_LO   equ &0100
TBL_HI   equ &0200
PILE     equ &0C00             ; pile de &0B70 a &0BFF


         org &1000

start
         di
         ld sp,PILE

; ---- Gate Array  ROM basse et haute coupees  MODE 0 de la page gardee ----
         ld bc,&7F8C
         out (c),c

         call make_table
         call make_rev
         call make_postab
         ld hl,pix3_tab        ; table des pixels recopiee en page 0
         ld de,PIX3
         ld bc,4
         ldir
         call gen_sprites
         ld hl,int_tpl         ; routine d interruption en &0038
         ld de,&0038
         ld bc,int_end-int_tpl
         ldir
         ld hl,pal_black       ; tout en noir puis ecran efface et CRTC
         call set_pal
         ld bc,&7F8D           ; MODE 1
         out (c),c
         call cls
         ld hl,crtc_tab
         ld d,6
crtc_lp
         ld a,(hl)
         inc hl
         ld b,&BC
         out (c),a
         ld a,(hl)
         inc hl
         ld b,&BD
         out (c),a
         dec d
         jr nz,crtc_lp
         ld a,&FF
         ld (v_lfac),a
         call snd_init
         ld hl,hisc
         ld b,6
st_h0
         ld (hl),0
         inc hl
         djnz st_h0
         xor a
         ld (lang),a
         ld (cur_pl),a
         ld (ctrl),a
         inc a
         ld (ctrl2),a
         ld (nplay),a
         ld (plast),a
         call intro_enter
         xor a                 ; compteur de VBL a zero avant les interruptions
         ld (vbl_cnt),a
         ld (in_big),a
         im 1
         ei
         jp main_lp

int_tpl                        ; recopiee en &0038
         jp isr
int_end

; ============================================================
; Initialisation de la partie  de la manche et du tour
; ============================================================
game_init
         ld a,1                ; les deux joueurs a zero  routine 02B3
         call ctx_set
         call pl_reset
         xor a
         call ctx_set
         call pl_reset
         ld a,(nplay)
         cp 2
         ld a,1
         jr nz,gi_1
         ld a,3
gi_1
         ld (alive),a
         ld a,3
         ld (rstbag),a
         xor a
         ld (level),a
         ld (prot),a
         ld (prot+1),a
         call level_init
         jp round_init

; ---- nouvelle manche  routine 0CE4 ----
level_init
         ld a,124
         ld (remaining),a
         ld a,&FF
         ld (doors),a
         xor a
         ld (f_c7),a
         ld hl,money_rom
         ld de,money_grid
         ld bc,247
         ldir
         ld hl,&C000           ; ecran efface puis labyrinthe redessine
         ld de,&C001
         ld bc,&3FFF
         ld (hl),0
         ldir
         call draw_maze
         call draw_money
         ld a,(plast)
         or a
         call nz,plast_draw
         ld a,1                ; ecran efface  les deux scores a redessiner
         call ctx_set
         call shown_rst
         xor a
         call ctx_set
         call shown_rst
         ld hl,obj0+OEON       ; plus aucun sprite a effacer ni a dessiner
         ld de,OBJ_SIZE
         ld b,NOBJ
li_1
         ld (hl),0
         push hl
         push de
         ld de,ONON-OEON
         add hl,de
         ld (hl),0
         pop de
         pop hl
         add hl,de
         djnz li_1
         ret

; ---- reglages selon la manche  routine 0222 ----
level_setup
         ld a,(level)
         cp 7
         jr c,ls_1
         ld a,7
ls_1
         ld c,a                ; C = manche limitee a 7
         srl a                 ; seuils du sac  table 0735 + 4 x manche / 2
         add a,a
         add a,a
         ld e,a
         ld d,0
         ld hl,grow_all
         add hl,de
         ld (thr_ptr),hl
         ld hl,400             ; duree puissance = 400 - 50 x manche
         ld b,c
         inc b
ls_2
         dec b
         jr z,ls_3
         ld de,-50
         add hl,de
         jr ls_2
ls_3
         ld (pw_len),hl
         ld hl,650             ; ecart des fantomes = 650 - 200 x manche / 2
         ld a,c
         srl a
         ld b,a
         inc b
ls_4
         dec b
         jr z,ls_5
         ld de,-200
         add hl,de
         jr ls_4
ls_5
         ld (gh_gap),hl
         ld a,c                ; agressivite = 190 + 10 x manche  maxi 240
         add a,a
         ld b,a
         add a,a
         add a,a
         add a,b
         add a,190
         cp 240
         jr c,ls_6
         ld a,240
ls_6
         ld (aggr),a
         ret

; ---- debut de tour  routines 026B et 056A ----
round_init
         ld hl,0               ; plus de joueur en train de reapparaitre
         ld (rs_t),hl
         call level_setup
         xor a
         ld (slow),a
         ld (flee),a
         ld hl,0
         ld (dyn_rec),hl
         call inv_cache
         ld (dyn_rec1),hl
         call inv_cache
         xor a
         call ri_pl
         ld a,1
         call ri_pl
         ld hl,obj1            ; les 4 fantomes  routine 02CE puis 0310
         ld (gp_rec),hl
         ld hl,gh_init
         ld (gp_tab),hl
         ld hl,1
         ld (gp_delay),hl
         ld b,4
ri_g
         push bc
         ld hl,(gp_rec)
         call load_obj
         ld hl,(gp_tab)
         ld de,cur_pref        ; preferences de direction  table 0300
         ld bc,4
         ldir
         ld (cur_start),hl     ; position et direction de depart  table 0334
         ld bc,5
         add hl,bc
         ld (gp_tab),hl
         ld a,1
         ld (cur_isg),a
         ld hl,(gp_delay)
         call ghost_start
         call save_obj
         ld hl,(gp_delay)
         ld de,(gh_gap)
         add hl,de
         ld (gp_delay),hl
         ld hl,(gp_rec)
         ld de,OBJ_SIZE
         add hl,de
         ld (gp_rec),hl
         pop bc
         djnz ri_g
         ld a,S_START          ; pause de depart  etat 05FF  le temps de la musique
         ld (state),a
         ld a,(mus_next)
         ld (mus_req),a
         jp show_info

; ---- depart d un fantome  routine 0310  HL = attente en images ----
ghost_start
         ld (cur_tim),hl
         ld a,1
         ld (cur_st),a
         ld (cur_vis),a
         xor a
         ld (cur_alw),a
         ld (cur_rev),a
         ld hl,(cur_start)
         ld a,(hl)             ; X octet haut puis bas
         ld (cur_xh),a
         inc hl
         ld a,(hl)
         ld (cur_x),a
         inc hl
         ld a,(hl)
         ld (cur_yh),a
         inc hl
         ld a,(hl)
         ld (cur_y),a
         inc hl
         ld a,(hl)
         ld (cur_dir),a
         ld (cur_last),a
         jp set_vel

; ============================================================
; Copie d un objet dans l espace de travail et retour
; ============================================================
load_obj                       ; partie logique seulement  LDI deroule plus rapide que LDIR
         ld (cur_rec),hl
         ld de,cur
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ret
save_obj
         ld hl,cur
         ld de,(cur_rec)
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ret

; ============================================================
; Boucle principale
; ============================================================
main_lp
         call wait_frames      ; A = images ecoulees  pas de logique a faire
         ld (steps),a
         ld hl,disp_cnt
         inc (hl)
         call input_frame      ; touches  pause
         ld a,(state)
         cp S_MENU
         jr nc,ml_lg
         call composite        ; juste apres la VBL
         call scores_draw
ml_lg
         ld hl,frame_cnt
         inc (hl)
         call inputs
         ld a,(state)          ; aiguillage selon l etat comme JSR C8B1
         add a,a
         ld e,a
         ld d,0
         ld hl,st_tab
         add hl,de
         ld e,(hl)
         inc hl
         ld d,(hl)
         ex de,hl
         ld de,ml_ret
         push de
         jp (hl)
ml_ret
         ld a,(state)          ; en jeu seulement  sinon c est l interruption
         cp S_MENU
         call c,snd_tick
         ld hl,steps
         dec (hl)
         jr nz,ml_lg
         ld a,(state)
         cp S_MENU
         call c,snd_out
         ld a,(state)
         cp S_MENU
         jp nc,main_lp
         call prepare_all      ; calculs d affichage pour le prochain passage
         jp main_lp

st_tab
         defw st_start,st_normal,st_power,st_eat,st_death
         defw st_dep1,st_dep2,st_lclr,st_over,st_menu,st_intro
         defw st_cred

; ---- minuterie d etat  retenue si ecoulee ----
s_tick
         ld hl,(s_timer)
         dec hl
         ld (s_timer),hl
         ld a,h
         or l
         ret nz
         ld hl,(s_reload)
         ld (s_timer),hl
         scf
         ret

; ============================================================
; Etat depart  musique de debut de tour
; ============================================================
st_start
         ld a,(mus_req)        ; depart quand la musique est finie  routine 05FF
         ld hl,m_flag
         or (hl)
         ret nz
         call hide_info
         ld a,S_NORMAL
         ld (state),a
         ret

; ============================================================
; Etat normal  routine 0402
; ============================================================
st_normal
         xor a
         ld (eat_cnt),a
         ld (flee),a
         call sn_pl
         ld a,(state)
         cp S_NORMAL
         ret nz
         ld a,1
         call sn_pl
         ld a,(state)
         cp S_NORMAL
         ret nz
         ld a,(remaining)      ; plus de billets  fin de manche
         or a
         jr nz,sn_3
         ld a,S_LCLR
         ld (state),a
         ld hl,161
         ld (s_timer),hl
         ret
sn_3
         ld a,1                ; un fantome touche un joueur  routine 0348
         call sn_gh
         ld a,(state)
         cp S_NORMAL
         ret nz
         xor a
         call sn_gh
         ld a,(state)
         cp S_NORMAL
         ret nz
         call pvp
         ld a,(state)
         cp S_NORMAL
         ret nz
         jp ghosts_all

sn_pl                          ; A = joueur  deplacement  billets  depot  porte
         ld c,a
         inc a
         ld b,a
         ld a,(alive)
         and b
         ret z
         ld a,c
         call ctx_set
         ld a,(cur_pl)         ; protection qui s ecoule
         ld e,a
         ld d,0
         ld hl,prot
         add hl,de
         ld a,(hl)
         or a
         jr z,snp_0
         dec (hl)
snp_0
         call rs_tick
         ret nz
         ld hl,(pl_obj)
         call load_obj
         call cur_update
         call tunnel
         ld a,(m_scale)        ; sac plein  plus de ramassage
         cp 16
         call nz,pickup
         call dep_check
         jr nc,snp_1
         call save_obj
         ld a,(cur_pl)
         ld (act_pl),a
         ld a,S_DEP1           ; depot au coffre  etat 06FB
         ld (state),a
         ld a,5
         ld (fx_req),a
         ld hl,8
         ld (s_timer),hl
         ld (s_reload),hl
         ld hl,(pl_obj)        ; le sac se vide a l echelle exacte
         ld (dyn_rec1),hl
         call inv_cache
         xor a
         ld (dyn_shape1),a
         ld (dyn_frz1),a
         ld a,(m_scale)
         ld (dyn_scale1),a
         ret
snp_1
         ld a,(f_c7)
         or a
         jp z,save_obj
         call power_start
         jp save_obj

sn_gh                          ; A = joueur  touche par un fantome
         ld c,a
         inc a
         ld b,a
         ld a,(alive)
         and b
         ret z
         ld a,c
         call ctx_set
         call rs_get           ; joueur en train de reapparaitre  intouchable
         ret nz
         ld hl,obj1
         ld b,4
sn_4
         push bc
         push hl
         ld de,OST
         add hl,de
         ld a,(hl)
         pop hl
         cp &FF
         jr z,sn_5
         cp 2
         jr nz,sn_6
sn_5
         ld de,(pl_obj)
         push hl
         call hit
         pop hl
         jr nc,sn_6
         pop bc
         ld a,(nplay)          ; a deux  le joueur repart seul
         cp 2
         ld a,(cur_pl)
         jp z,pl_kill
         ld (act_pl),a
         jp death_start
sn_6
         ld de,OBJ_SIZE
         add hl,de
         pop bc
         djnz sn_4
         ret

pvp                            ; deux joueurs qui se touchent  le plus gros sac mange l autre
         ld a,(alive)
         cp 3
         ret nz
         ld hl,(prot)
         ld a,h
         or l
         ret nz
         ld hl,(rs_t)          ; un joueur en train de reapparaitre
         ld a,h
         or l
         ret nz
         ld hl,obj0
         ld de,obj5
         call hit
         jr c,pv_1
         ld hl,obj5
         ld de,obj0
         call hit
         ret nc
pv_1
         xor a
         call ctx_set
         ld a,(m_scale)
         ld (pv_s0),a
         ld a,(m_cnt)
         ld (pv_c0),a
         ld a,1
         call ctx_set
         ld a,(m_scale)
         ld b,a
         ld a,(pv_s0)
         cp b
         ret z                 ; sacs egaux  rien
         jr c,pv_2
         ld a,(m_cnt)          ; joueur 1 mange le joueur 2
         ld c,a
         push bc
         xor a
         call ctx_set
         pop bc
         call bag_add
         ld a,1                ; le joueur 2 repart seul
         jp pl_kill
pv_2
         ld a,(pv_c0)          ; joueur 2 mange le joueur 1
         ld c,a
         call bag_add
         xor a                 ; le joueur 1 repart seul
         jp pl_kill


; ============================================================
; A deux joueurs  le joueur mange repart seul
; rs_t  150 a 126  il clignote sur place  125 a 101  cache
; 100  replace au depart avec un sac vide  100 a 1  il joue en clignotant
; intouchable par les fantomes et par l autre joueur
; ============================================================
pl_kill                        ; A = joueur mange
         push af
         call ctx_set
         pop af
         ld e,a
         ld d,0
         inc a
         ld b,a
         ld hl,rstbag          ; son sac repartira vide
         ld a,(hl)
         or b
         ld (hl),a
         ld hl,rs_t
         add hl,de
         ld (hl),150
         ld a,1
         ld (p_blink),a
         ld a,3                ; bruitage de la mort  sans la musique
         ld (fx_req),a
         ret

rs_get                         ; NZ si le joueur en place est en train de reapparaitre
         ld a,(cur_pl)
         ld e,a
         ld d,0
         ld hl,rs_t
         add hl,de
         ld a,(hl)
         or a
         ret

rs_tick                        ; NZ si le joueur en place ne bouge pas a cette image
         call rs_get
         ret z
         dec (hl)
         ld a,(hl)
         or a
         jr nz,qrt_1
         ld (p_blink),a        ; fin de la protection
         ret
qrt_1
         cp 125
         jr nz,qrt_2
         xor a                 ; il disparait
         ld (p_vis),a
         ld (p_blink),a
         inc a
         ret
qrt_2
         cp 100
         jr nz,qrt_3
         ld a,(cur_pl)         ; il revient au depart
         call ri_pl
         ld a,1
         ld (p_blink),a
         or a
         ret
qrt_3
         jr c,qrt_4            ; moins de 100  il joue
         or a
         ret
qrt_4
         xor a
         ret

rs_t     defb 0,0              ; compte a rebours par joueur

bag_add                        ; C billets en plus  taille du sac recalculee
         ld a,(m_cnt)
         add a,c
         cp 64
         jr c,ba_0
         ld a,64
ba_0
         ld (m_cnt),a
         ld hl,(thr_ptr)
         ld de,grow_scl
         ld b,4
         ld c,6
ba_1
         ld a,(m_cnt)
         cp (hl)
         jr c,ba_2
         ld a,(de)
         ld c,a
ba_2
         inc hl
         inc de
         djnz ba_1
         ld a,c
         ld (m_scale),a
         ret

; ---- entree en mode puissance  routine 0440 ----
power_start
         ld a,(cur_pl)
         ld (pw_own),a
         ld a,S_POWER
         ld (state),a
         ld a,1
         ld (slow),a
         ld (flee),a
         ld (p_form),a
         xor a
         ld (p_blink),a
         ld a,(cur_xh)         ; les fantomes fuient vers le point oppose
         neg
         ld (tgt_x),a
         ld a,(cur_yh)
         neg
         ld (tgt_y),a
         ld a,(f_cb)
         ld (cur_dir),a
         ld (cur_last),a
         call set_vel
         ld hl,(pw_len)
         ld (p_timer),hl
         call clear_rev
         ld bc,&0405           ; 50 points
         jp add_score

clear_rev                      ; les fantomes peuvent faire demi tour  routine 0481
         ld hl,obj1+OREV
         ld de,OBJ_SIZE
         ld b,4
cr_1
         ld (hl),0
         add hl,de
         djnz cr_1
         ret

; ---- arrivee au centre du coffre avec des billets ----
dep_check                      ; retenue si depot
         ld a,(cur_node)
         or a
         ret z
         ld a,(cur_col)
         cp 7
         jr nz,dk_no
         ld a,(cur_pos)
         cp 9
         jr nz,dk_no
         ld a,(m_cnt)
         or a
         ret z
         scf
         ret
dk_no
         or a
         ret

; ============================================================
; Etat puissance  routine 061A
; ============================================================
st_power
         xor a
         call sp_pl
         ld a,1
         call sp_pl
         ld a,(pw_own)         ; seul ce joueur mange les fantomes  routine 035B
         call ctx_set
         ld hl,obj1
         ld b,4
sp_1
         push bc
         push hl
         ld de,OST
         add hl,de
         ld a,(hl)
         pop hl
         or a
         jr z,sp_2
         ex de,hl
         ld hl,(pl_obj)
         push de
         call hit
         pop hl
         jr nc,sp_2
         pop bc
         jp eat_start
sp_2
         ld de,OBJ_SIZE
         add hl,de
         pop bc
         djnz sp_1
         call ghosts_all
         ld hl,(p_timer)
         dec hl
         ld (p_timer),hl
         ld a,h
         or l
         ret nz
         ld a,(p_blink)
         or a
         jr nz,sp_end
         ld a,1                ; puis clignotement
         ld (p_blink),a
         ld hl,100
         ld (p_timer),hl
         ret
sp_end
         ld a,S_NORMAL
         ld (state),a
         xor a
         ld (p_blink),a
         ld (p_form),a
         ld (slow),a
         jp clear_rev

sp_pl                          ; A = joueur  deplacement en mode puissance
         ld c,a
         inc a
         ld b,a
         ld a,(alive)
         and b
         ret z
         ld a,c
         call ctx_set
         call rs_tick
         ret nz
         ld hl,(pl_obj)
         call load_obj
         call cur_update
         call tunnel
         call door_close
         call pickup
         jp save_obj

; ============================================================
; Fantome aspire  etats 067B puis 06C4
; le fantome retrecit d une echelle toutes les 2 images de 20 a 0
; pendant ce temps l aspirateur cache grossit  puis il reapparait
; et reprend sa taille de 24
; ============================================================
eat_start
         ld a,2                ; bruitage du fantome aspire
         ld (fx_req),a
         ld a,255              ; caches vides
         ld (cache0),a
         ld (cache1),a
         ld (eat_rec),hl
         ld (dyn_rec),hl       ; emplacement 0  le fantome qui retrecit
         call inv_cache
         ld a,S_EAT
         ld (state),a
         ld hl,eat_cnt
         inc (hl)
         ld a,2
         ld (dyn_shape),a
         ld a,20
         ld (g_scale),a
         ld (dyn_scale),a
         ld hl,(pl_obj)        ; emplacement 1  l aspirateur fige qui grossit
         ld (dyn_rec1),hl
         call inv_cache
         ld a,1
         ld (dyn_shape1),a
         ld (dyn_frz1),a
         ld a,24
         ld (p_scale),a
         ld (dyn_scale1),a
         ld a,1
         ld (eat_phase),a
         ld hl,2
         ld (s_timer),hl
         ld (s_reload),hl
         ret

st_eat
         ld a,(pw_own)
         call ctx_set
         call s_tick
         ret nc
         ld a,(eat_phase)
         cp 1
         jr nz,se_ph2
         ld a,(g_scale)        ; le fantome retrecit
         dec a
         ld (g_scale),a
         ld (dyn_scale),a
         jr z,se_gone
         ld hl,p_scale         ; l aspirateur grossit  routine 06B9
         inc (hl)
         ld a,(hl)
         ld (dyn_scale1),a
         ret
se_gone
         ld hl,0
         ld (dyn_rec),hl
         call inv_cache
         ld hl,(eat_rec)       ; le fantome repart de son entree
         call load_obj
         ld a,(eat_cnt)
         ld b,a
         ld hl,0
         ld de,(gh_gap)
se_0
         add hl,de
         djnz se_0
         call ghost_start
         call save_obj
         xor a                 ; l aspirateur s anime de nouveau
         ld (dyn_frz1),a
         ld a,2
         ld (eat_phase),a
         ld a,(eat_cnt)        ; 100 200 400 800 points  table 06BC
         ld b,a
         ld c,1
se_p
         dec b
         jr z,se_p2
         sla c
         jr se_p
se_p2
         ld a,5
         ld (fx_req),a
         ld b,3
         jp add_score
se_ph2
         ld a,(p_scale)        ; l aspirateur reprend sa taille  routine 06C4
         cp 24
         jr z,se_end
         dec a
         ld (p_scale),a
         ld (dyn_scale1),a
         ret
se_end
         ld hl,0
         ld (dyn_rec1),hl
         call inv_cache
         ld a,S_POWER
         ld (state),a
         ret

; ============================================================
; Mort du joueur  etat 04DF
; ============================================================
death_start
         ld a,3                ; bruitage de la mort
         ld (fx_req),a
         ld (eat_rec),hl
         ld a,S_DEATH
         ld (state),a
         ld hl,obj1+OVIS       ; fantomes figes  seul le responsable reste anime
         ld de,OBJ_SIZE
         ld b,4
ds_1
         ld (hl),2
         add hl,de
         djnz ds_1
         ld hl,(eat_rec)
         ld de,OVIS
         add hl,de
         ld (hl),1
         ld hl,7
         ld (s_timer),hl
         ld (s_reload),hl
         ld hl,(pl_obj)        ; le sac retrecit a l echelle exacte
         ld (dyn_rec1),hl
         call inv_cache
         xor a
         ld (dyn_shape1),a
         ld (dyn_frz1),a
         ld a,(m_scale)
         ld (dyn_scale1),a
         ret

st_death
         ld a,(act_pl)
         call ctx_set
         call s_tick
         ret nc
         ld a,(m_scale)        ; le sac retrecit jusqu a disparaitre
         or a
         jr z,sd_1
         dec a
         ld (m_scale),a
         ld (dyn_scale1),a
         ret nz
         ld hl,0               ; echelle 0  plus rien a dessiner
         ld (dyn_rec1),hl
         call inv_cache
         ld (p_vis),a
         ret
sd_1
         ld a,3                ; musique apres une mort
         ld (mus_next),a
         ld a,(act_pl)
         inc a
         ld b,a
         ld hl,rstbag          ; son sac repart vide
         ld a,(hl)
         or b
         ld (hl),a
         ld a,(nplay)          ; a deux  pas de vies  on repart sans le sac
         cp 2
         jp z,round_init
         ld a,(lives)
         dec a
         ld (lives),a
         jp p,round_init
         ld a,b                ; plus de vie  hors jeu
         cpl
         ld hl,alive
         and (hl)
         ld (hl),a
         jp nz,round_init      ; l autre continue seul
         ld a,S_OVER           ; plus de vie  fin de partie  END comme en 0E9F
         ld (state),a
         ld hl,500
         ld (s_timer),hl
         ld a,&F0
         ld (txt_mask),a
         ld a,T_END
         call get_txt
         ld e,124
         jp print_c

st_over                        ; 10 secondes ou feu apres 1 seconde  puis menu
         ld hl,(s_timer)
         dec hl
         ld (s_timer),hl
         ld a,h
         or l
         jr z,sov_m
         ld de,450
         or a
         sbc hl,de
         jr c,sov_1
         xor a
         ld (kedge),a
         ret
sov_1
         ld a,(kedge)
         and &10
         ret z
sov_m
         xor a
         ld (kedge),a
         call hi_both
         jp menu_enter

; ============================================================
; Depot au coffre  etats 06FB puis 06E0
; ============================================================
st_dep1
         ld a,(act_pl)
         call ctx_set
         call s_tick
         ret nc
         ld a,(m_scale)        ; le sac se vide d une taille toutes les 8 images
         cp 6
         jr z,sd1_1
         dec a
         ld (m_scale),a
         ld (dyn_scale1),a
         ret
sd1_1
         ld hl,0
         ld (dyn_rec1),hl
         call inv_cache
         ld a,S_DEP2
         ld (state),a
         ld a,6
         ld (fx_req),a
         ld hl,2
         ld (s_timer),hl
         ld (s_reload),hl
         ret

st_dep2
         ld a,(act_pl)
         call ctx_set
         ld a,(m_cnt)
         or a
         jr nz,sd2_1
         ld a,S_NORMAL
         ld (state),a
         ret
sd2_1
         call s_tick
         ret nc
         ld hl,m_cnt           ; 20 points par billet depose
         dec (hl)
         ld bc,&0402
         jp add_score

; ============================================================
; Fin de manche  etat 054B
; ============================================================
st_lclr
         ld hl,(s_timer)
         dec hl
         ld (s_timer),hl
         ld a,h
         or l
         ret nz
         ld a,4                ; musique de nouvelle manche
         ld (mus_next),a
         ld a,3                ; les sacs repartent vides
         ld (rstbag),a
         ld a,(nplay)          ; a deux  fin apres nround manches
         cp 2
         jr nz,slc_1
         ld a,(level)
         inc a
         ld hl,nround
         cp (hl)
         jp nc,match_end
slc_1
         ld hl,level
         inc (hl)
         call level_init
         jp round_init

; ============================================================
; Fantomes  routines 04CC 058E et 0C05
; ============================================================
ghosts_all
         ld hl,obj1
         ld b,4
ga_1
         push bc
         push hl
         ld de,OST             ; fantome en attente  minuterie sans copie
         add hl,de
         ld a,(hl)
         cp 2
         jr nc,ga_2
         or a
         jr z,ga_3
         inc hl
         ld e,(hl)
         inc hl
         ld d,(hl)
         dec de
         ld (hl),d
         dec hl
         ld (hl),e
         ld a,d
         or e
         jr nz,ga_3
         dec hl
         ld (hl),2
         jr ga_3
ga_2
         pop hl
         push hl
         call load_obj
         call ghost_update
         call save_obj
ga_3
         pop hl
         ld de,OBJ_SIZE
         add hl,de
         pop bc
         djnz ga_1
         ret

ghost_update
         ld a,(cur_st)
         or a
         ret z
         cp 1
         jr nz,gu_2
         ld hl,(cur_tim)       ; en attente
         dec hl
         ld (cur_tim),hl
         ld a,h
         or l
         ret nz
         ld a,2
         ld (cur_st),a
         ret
gu_2
         cp 2
         jp nz,ghost_ai
         call move             ; entree dans le labyrinthe
         ld hl,(cur_y)
         ld a,h
         or l
         ld hl,(cur_x)
         jr nz,gu_3
         ld de,&3080           ; X = 48 et demi ou moins 48 et demi
         or a
         sbc hl,de
         jr z,gu_act
         ld hl,(cur_x)
         ld de,&CF80
         or a
         sbc hl,de
         jr z,gu_act
         ret
gu_3
         ld hl,(cur_y)         ; Y = 64 et demi ou moins 64 et demi
         ld de,&4080
         or a
         sbc hl,de
         jr z,gu_act
         ld hl,(cur_y)
         ld de,&BF80
         or a
         sbc hl,de
         ret nz
gu_act
         ld a,&FF
         ld (cur_st),a
         xor a
         ld (cur_alw),a
         ld a,(cur_dir)
         call reverse
         ld (cur_rev),a
         ret

; ---- intelligence des fantomes  routine 0C05 ----
ghost_ai
         call move
         ld a,(cur_node)
         or a
         ret z
         ld a,(flee)           ; cible  le joueur ou le point oppose
         or a
         jr z,ai_p
         ld a,(tgt_x)
         ld d,a
         ld a,(tgt_y)
         ld e,a
         jr ai_t
ai_p
         ld a,(alive)
         cp 3
         jr z,ai_n2
         ld hl,obj0
         rra
         jr c,ai_pt
         ld hl,obj5
ai_pt
         push hl
         ld bc,OXH
         add hl,bc
         ld d,(hl)
         pop hl
         ld bc,OYH
         add hl,bc
         ld e,(hl)
         jr ai_t
ai_n2
         ld hl,obj0            ; deux joueurs  le plus proche
         call ai_dist
         ld (ai_d0),a
         ld hl,obj5
         call ai_dist
         ld b,a
         ld a,(ai_d0)
         cp b
         ld hl,obj0
         jr c,ai_pt
         jr z,ai_pt
         ld hl,obj5
         jr ai_pt
ai_dist                        ; HL = joueur  distance approchee au fantome en cours
         push hl
         ld bc,OXH
         add hl,bc
         ld a,(hl)
         sra a
         ld b,a
         ld a,(cur_xh)
         sra a
         sub b
         jp p,ad_1
         neg
ad_1
         ld c,a
         pop hl
         ld de,OYH
         add hl,de
         ld a,(hl)
         sra a
         ld b,a
         ld a,(cur_yh)
         sra a
         sub b
         jp p,ad_2
         neg
ad_2
         add a,c
         ret
ai_t
         ld c,0                ; C = directions souhaitees  routine 0C7F
         ld a,(cur_xh)
         ld b,a
         ld a,d
         cp b
         jr z,ai_1
         call scmp             ; cible plus a droite
         ld c,1
         jr nc,ai_1
         ld c,2
         jr ai_1
ai_1
         ld a,(cur_yh)
         ld b,a
         ld a,e
         cp b
         jr z,ai_2
         call scmp
         ld a,8
         jr nc,ai_1b
         ld a,4                ; cible plus bas
ai_1b
         or c
         ld c,a
ai_2
         ld a,c
         ld (want),a
         call base_dirs        ; directions permises  routine 0AC9
         ld (alw_now),a
         ld b,a
         ld a,(cur_alw)        ; meme carrefour que le precedent  on continue
         cp b
         ret z
         ld hl,cur_pref        ; 1er passage  preference souhaitee et hasard
         ld b,4
ai_3
         ld a,(hl)
         ld c,a
         ld a,(want)
         and c
         jr z,ai_4
         ld a,(alw_now)
         and c
         jr z,ai_4
         ld a,(cur_rev)
         cp c
         jr z,ai_4
         call rnd
         ld d,a
         ld a,(aggr)
         cp d
         jr c,ai_4
         ld a,c
         jr ai_set
ai_4
         inc hl
         djnz ai_3
         ld hl,cur_pref+3      ; 2e passage  toute direction permise
         ld b,4
ai_5
         ld a,(alw_now)
         and (hl)
         jr z,ai_6
         ld c,a
         ld a,(cur_rev)
         cp c
         ld a,c
         jr nz,ai_set
ai_6
         dec hl
         djnz ai_5
         ld a,(alw_now)        ; impasse  derniere valeur testee
         ld hl,cur_pref
         and (hl)
ai_set
         ld (cur_dir),a
         ld (cur_last),a
         call reverse
         ld (cur_rev),a
         ld a,(alw_now)
         ld (cur_alw),a
         jp set_vel

; ---- comparaison signee  retenue si A plus petit que B ----
scmp
         xor &80
         ld d,a
         ld a,b
         xor &80
         ld b,a
         ld a,d
         cp b
         ret

reverse                        ; table 0CAE
         cp 1
         jr nz,rv_1
         ld a,2
         ret
rv_1
         cp 2
         jr nz,rv_2
         ld a,1
         ret
rv_2
         cp 4
         jr nz,rv_3
         ld a,8
         ret
rv_3
         cp 8
         ld a,4
         ret z
         xor a
         ret

rnd                            ; generateur pseudo aleatoire
         ld a,(seed)
         ld d,a
         add a,a
         add a,a
         add a,d
         add a,&1B
         ld (seed),a
         ret

; ============================================================
; Collision  routine 0372  HL = objet qui touche  DE = objet touche
; point avant de HL puis centre de HL dans la boite de DE
; ============================================================
hit
         push de
         push hl
         ld de,OLAST
         add hl,de
         ld a,(hl)
         and &0E
         ld e,a
         ld d,0
         ld hl,front_tab
         add hl,de
         ld c,(hl)             ; decalage X
         inc hl
         ld b,(hl)             ; decalage Y
         pop hl
         push hl
         ld de,OXH
         add hl,de
         ld a,(hl)
         ld (h_ax),a
         add a,c
         ld (h_px),a
         ld de,OYH-OXH
         add hl,de
         ld a,(hl)
         ld (h_ay),a
         add a,b
         ld (h_py),a
         pop hl
         pop de
         ld hl,OXH             ; position de l objet touche
         add hl,de
         ld a,(hl)
         ld (h_vx),a
         ld hl,OYH
         add hl,de
         ld a,(hl)
         ld (h_vy),a
         call in_box
         ret c
         ld a,(h_ax)
         ld (h_px),a
         ld a,(h_ay)
         ld (h_py),a

in_box                         ; VX a VX+2 et VY-2 a VY+2  signe
         ld a,(h_vx)
         xor &80
         ld b,a
         ld a,(h_px)
         xor &80
         cp b
         jr c,ib_no
         ld c,a
         ld a,(h_vx)
         add a,2
         xor &80
         cp c
         jr c,ib_no
         ld a,(h_vy)
         sub 2
         xor &80
         ld b,a
         ld a,(h_py)
         xor &80
         cp b
         jr c,ib_no
         ld c,a
         ld a,(h_vy)
         add a,2
         xor &80
         cp c
         jr c,ib_no
         scf
         ret
ib_no
         or a
         ret

; ============================================================
; Score sur 6 chiffres  B = rang du chiffre  C = valeur a ajouter
; rang 5 = unites  4 = dizaines  3 = centaines
; ============================================================
add_score
         ld hl,score
         ld e,b
         ld d,0
         add hl,de
         ld a,(hl)
         add a,c
as_1
         cp 10
         jr c,as_2
         sub 10
         ld (hl),a
         ld a,b
         or a
         jr z,as_3
         dec b
         dec hl
         ld a,(hl)
         inc a
         jr as_1
as_2
         ld (hl),a
as_3
         ld a,1
         ld (score_dirty),a
         ld a,(bonus)          ; vie en plus a 10000 points  une seule fois
         or a
         ret nz
         ld a,(score)
         ld hl,score+1
         or (hl)
         ret z
         ld a,1
         ld (bonus),a
         ld hl,lives
         inc (hl)
         ld a,2
         ld (mus_req),a
         ret

draw_score                     ; en haut a gauche comme l original  zeros de tete masques
         xor a
         ld (score_dirty),a
         ld hl,score
         ld d,12               ; joueur 1  colonne octet 12  joueur 2  colonne 40
         ld a,(cur_pl)
         or a
         jr z,dsc_0
         ld d,40
dsc_0
         ld c,0                ; C = 1 des qu un chiffre non nul est passe
         ld b,6
dsc_1
         ld a,(hl)
         or c
         jr nz,dsc_2
         ld a,b
         cp 1
         jr z,dsc_2
         ld a,10               ; blanc
         jr dsc_3
dsc_2
         ld c,1
         ld a,(hl)
dsc_3
         push bc
         push hl
         push de               ; deja affiche  on passe
         ld de,shown-score
         add hl,de
         pop de
         cp (hl)
         jr z,dsc_4
         ld (hl),a
         ld e,6
         call put_digit
dsc_4
         pop hl
         pop bc
         inc hl
         inc d
         inc d
         djnz dsc_1
         ret

; ---- PUT_DIGIT  A = chiffre ou 10 pour blanc  D = octet X  E = ligne Y ----
put_digit
         push de
         cp 10
         jr nz,pd_1
         ld hl,blank14
         jr pd_2
pd_1
         ld l,a                ; HL = font + chiffre x 14
         ld h,0
         add hl,hl
         ld c,l
         ld b,h
         add hl,hl
         add hl,hl
         add hl,hl
         or a
         sbc hl,bc
         ld bc,font
         add hl,bc
pd_2
         ex de,hl              ; DE = dessin  H = X  L = Y
         ld b,7
pd_3
         push bc
         push hl
         ld a,l
         ld c,h
         call getline
         ld a,c
         add a,l
         ld l,a
         ld a,(de)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld (hl),a
         inc de
         pop hl
         pop bc
         inc l
         djnz pd_3
         pop de
         ret

; ---- vies en haut au centre et manche en bas au centre pendant le depart ----
show_info                      ; vies en haut  manche en bas au centre
         ld a,(nplay)
         cp 2
         jr z,shi_2
         xor a
         ld d,31
         call shi_l
         jr shi_lv
shi_2
shi_lv
         ld a,(level)          ; manche sur 2 chiffres
         inc a
         ld b,0
sh_0
         cp 10
         jr c,sh_1
         sub 10
         inc b
         jr sh_0
sh_1
         push af
         ld a,b
         or a
         jr nz,sh_2
         ld a,10
sh_2
         ld hl,lv_x
         ld d,(hl)
         ld e,246
         call put_digit
         pop af
         ld hl,lv_x
         ld d,(hl)
         inc d
         inc d
         ld e,246
         jp put_digit
shi_l                          ; A = joueur  D = colonne
         push de
         call ctx_set
         pop de
         ld a,(lives)
         or a
         jp p,shi_3
         ld a,10
shi_3
         ld e,6
         jp put_digit

hide_info
         ld a,10
         ld d,28
         ld e,6
         call put_digit
         ld a,10
         ld d,31
         ld e,6
         call put_digit
         ld a,10
         ld d,34
         ld e,6
         call put_digit
         ld hl,lv_x
         ld d,(hl)
         ld a,10
         ld e,246
         call put_digit
         ld hl,lv_x
         ld d,(hl)
         inc d
         inc d
         ld a,10
         ld e,246
         jp put_digit

; ---- billets dessines depuis la grille ----
draw_money
         ld hl,money_grid
         ld d,56
         ld b,13
dmo_1
         push bc
         ld e,20
         ld b,19
dmo_2
         ld a,(hl)
         or a
         jr z,dmo_3
         ld c,1
         call plot
         inc d
         call plot
         inc e
         call plot
         dec d
         call plot
         dec e
dmo_3
         inc hl
         ld a,e
         add a,12
         ld e,a
         djnz dmo_2
         ld a,d
         add a,12
         ld d,a
         pop bc
         djnz dmo_1
         ret

; ============================================================
; Affichage  1 a la fin de l image  prepare chaque sprite
; ============================================================
prepare_all
         xor a
         ld (rast_done),a
         ld hl,obj0
         ld b,NOBJ
pa_1
         push bc
         push hl
         ld a,b                ; joueur 1 en premier  joueur 2 en dernier
         cp NOBJ
         jr z,pa_p0
         cp 1
         jr z,pa_p1
         ld de,OST
         add hl,de
         ld a,(hl)
         pop hl
         push hl
         cp 2
         jr nc,pa_2
         ld de,ONON
         add hl,de
         ld (hl),0
         jp pa_3
         jr pa_2
pa_p0
         xor a
         jr pa_pp
pa_p1
         ld a,1
pa_pp
         ld c,a
         inc a
         ld b,a
         ld a,(alive)
         and b
         jr z,pa_out
         ld a,c
         call ctx_set
         jr pa_2
pa_out
         pop hl                ; joueur hors jeu
         push hl
         ld de,ONON
         add hl,de
         ld (hl),0
         jp pa_3
pa_2
         pop hl
         push hl
         call load_obj
         xor a
         ld (cur_non),a
         ld hl,(dyn_rec)       ; objet trace par le moteur vectoriel  emplacement 0
         ld de,(cur_rec)
         or a
         sbc hl,de
         jr nz,pa_m
         ld a,(dyn_shape)
         ld (v_shape),a
         ld a,(dyn_scale)
         ld (v_scale),a
         xor a
         ld (v_frz),a
         ld hl,PTS
         ld (v_buf),hl
         ld hl,cache0
         ld (v_cache),hl
         ld a,(hl)             ; cache vide et trace deja fait  sprite tout fait
         inc a
         jr nz,pa_dS
         ld a,(rast_done)
         or a
         jr nz,pa_n
pa_dS
         call prep_dyn
         jr pa_c
pa_m
         ld hl,(dyn_rec1)      ; emplacement 1
         ld de,(cur_rec)
         or a
         sbc hl,de
         jr nz,pa_n
         ld a,(dyn_shape1)
         ld (v_shape),a
         ld a,(dyn_scale1)
         ld (v_scale),a
         ld a,(dyn_frz1)
         ld (v_frz),a
         ld hl,PTS1
         ld (v_buf),hl
         ld hl,cache1
         ld (v_cache),hl
         ld a,(hl)             ; cache vide et trace deja fait  sprite tout fait
         inc a
         jr nz,pa_d1
         ld a,(rast_done)
         or a
         jr nz,pa_n
pa_d1
         call prep_dyn
         jr pa_c
pa_n
         call vis_set
         cp &FF
         call nz,calc_disp
pa_c
         ld hl,(cur_rec)       ; recopie des 7 champs prepares
         ld de,ONON
         add hl,de
         ex de,hl
         ld hl,cur_non
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
pa_3
         pop hl
         ld de,OBJ_SIZE
         add hl,de
         pop bc
         dec b
         jp nz,pa_1

         ret

; ============================================================
; Affichage par composition
;   pour chaque objet qui change  zone = ancien et nouveau rectangle
;   on y ajoute tout objet dont le nouveau rectangle la touche
;   zone recopiee dans le tampon sans le plan B  sprites dessines dedans
;   puis tampon recopie a l ecran  chaque octet ecrit une seule fois
; ============================================================
composite
         call build_rt
         xor a
         ld (asg_m),a
         ld hl,obj0
         ld (cp_obj),hl
         ld hl,RT
         ld c,1
         ld b,NOBJ
cp_1
         push bc
         push hl
         bit 2,(hl)            ; objet qui change
         jp z,cp_n
         ld a,(asg_m)
         and c
         jp nz,cp_n
         ld a,c
         ld (rg_m),a
         call rg_clear
         call add_n_e
         call grow_rg
         ld a,(asg_m)
         ld hl,rg_m
         or (hl)
         ld (asg_m),a
         pop hl
         pop bc
         push bc
         push hl
         ld a,(rg_m)           ; objet seul  dessin direct sans tampon
         cp c
         jr nz,cp_r
         call fast_one
         call plast_fix
         jr cp_n
cp_r
         call do_region
cp_n
         pop hl
         ld de,9
         add hl,de
         ld de,(cp_obj)
         ex de,hl
         ld bc,OBJ_SIZE
         add hl,bc
         ld (cp_obj),hl
         ex de,hl
         pop bc
         sla c
         dec b
         jp nz,cp_1

commit_all                     ; le nouveau dessin devient l ancien
         ld hl,obj0
         ld b,NOBJ
cm_1
         push bc
         push hl
         ld d,h
         ld e,l
         ld bc,ONON
         add hl,bc
         ex de,hl
         ld bc,OEON
         add hl,bc
         ex de,hl
         ldi
         ld a,(hl)             ; adresse du dessin
         inc hl
         ld c,(hl)
         inc hl
         push hl
         ld hl,OEPTR-OEBX
         add hl,de
         ld (hl),a
         inc hl
         ld (hl),c
         pop hl
         ldi
         ldi
         ldi
         ldi
         inc hl                ; miroir
         inc hl
         ld a,(hl)
         ld hl,OEHM-ONON
         add hl,de
         ld (hl),a
         pop hl
         ld de,OBJ_SIZE
         add hl,de
         pop bc
         djnz cm_1
         ret

fast_one                       ; HL = entree  objet seul  chaque octet ecrit une seule fois
         push hl
         ld hl,(cp_obj)
         ld de,OEON
         add hl,de
         ld a,(hl)
         cp 2
         jr z,fo_buf
         ld hl,(cp_obj)
         ld de,ONON
         add hl,de
         ld a,(hl)
         cp 2
         jr nz,fo_1
fo_buf
         pop hl                ; objet vectoriel  par le tampon
         jp do_region
fo_1
         pop hl
         ld a,(hl)
         ld (fo_fl),a
         inc hl
         ld de,fo_n
         ld bc,8
         ldir
         ld a,(fo_fl)
         bit 1,a
         jp z,fo_d
         bit 0,a
         jr nz,fo_s
         ld hl,fo_e            ; plus de nouveau dessin  ancien rectangle efface
         call clr_box
         jp fo_d
fo_s
         ld a,(fo_e+1)         ; bande au dessus du nouveau
         ld hl,fo_n+1
         cp (hl)
         jr nc,fo_s1
         ld a,(fo_e)
         ld (fb),a
         ld a,(fo_e+2)
         ld (fb+2),a
         ld a,(fo_e+1)
         ld (fb+1),a
         ld a,(fo_n+1)
         dec a
         ld hl,fo_e+3
         cp (hl)
         jr c,fo_s0
         ld a,(hl)
fo_s0
         ld (fb+3),a
         ld hl,fb
         call clr_box
fo_s1
         ld a,(fo_n+3)         ; bande au dessous du nouveau
         ld hl,fo_e+3
         cp (hl)
         jr nc,fo_s3
         ld a,(fo_e)
         ld (fb),a
         ld a,(fo_e+2)
         ld (fb+2),a
         ld a,(fo_e+3)
         ld (fb+3),a
         ld a,(fo_n+3)
         inc a
         ld hl,fo_e+1
         cp (hl)
         jr nc,fo_s2
         ld a,(hl)
fo_s2
         ld (fb+1),a
         ld hl,fb
         call clr_box
fo_s3
         ld a,(fo_e+1)         ; lignes communes  Y1 = max  Y2 = min
         ld hl,fo_n+1
         cp (hl)
         jr nc,fo_m1
         ld a,(hl)
fo_m1
         ld (fb+1),a
         ld a,(fo_e+3)
         ld hl,fo_n+3
         cp (hl)
         jr c,fo_m2
         ld a,(hl)
fo_m2
         ld (fb+3),a
         ld hl,fb+1
         cp (hl)
         jp c,fo_d
         ld a,(fo_e)           ; colonnes a gauche du nouveau
         ld hl,fo_n
         cp (hl)
         jr nc,fo_m4
         ld (fb),a
         ld a,(hl)
         dec a
         ld hl,fo_e+2
         cp (hl)
         jr c,fo_m3
         ld a,(hl)
fo_m3
         ld (fb+2),a
         ld hl,fb
         call clr_box
fo_m4
         ld a,(fo_n+2)         ; colonnes a droite du nouveau
         ld hl,fo_e+2
         cp (hl)
         jp nc,fo_d
         ld a,(hl)
         ld (fb+2),a
         ld a,(fo_n+2)
         inc a
         ld hl,fo_e
         cp (hl)
         jr nc,fo_m5
         ld a,(hl)
fo_m5
         ld (fb),a
         ld hl,fb
         call clr_box
fo_d
         ld a,(fo_fl)          ; nouveau dessin  remplace le plan B
         and 1
         ret z
         ld hl,(cp_obj)
         ld de,ONPTR
         add hl,de
         ld e,(hl)
         inc hl
         ld d,(hl)
         inc hl
         ld a,(hl)
         ld (r_bx),a
         inc hl
         ld a,(hl)
         ld (r_y),a
         inc hl
         ld a,(hl)
         ld (r_w),a
         inc hl
         ld a,(hl)
         ld (r_h),a
         inc hl
         ld a,(hl)
         ld (r_adj),a
         inc hl
         ld a,(hl)
         ld (r_adj+1),a
         inc hl
         ld a,(hl)
         or a
         jp nz,bh_scr
         jp ob_scr

clr_box                        ; HL = X1 Y1 X2 Y2  plan B efface a l ecran
         ld a,(hl)
         ld (r_bx),a
         ld b,a
         inc hl
         ld a,(hl)
         ld (r_y),a
         ld c,a
         inc hl
         ld a,(hl)
         sub b
         inc a
         ld (r_w),a
         inc hl
         ld a,(hl)
         sub c
         inc a
         ld (r_h),a

restore_rect                   ; efface en remettant le plan B a zero  boucle deroulee
         ld a,(r_w)            ; entree = fin - largeur x 5 octets
         ld e,a
         add a,a
         add a,a
         add a,e
         ld e,a
         ld d,0
         ld hl,rr_end
         or a
         sbc hl,de
         ld (rr_call+1),hl
         ld a,(r_y)
         call getline
         ld a,(r_bx)
         add a,l
         ld l,a
         ld a,(r_h)
         ld b,a
rr_1
         push hl
rr_call  call rr_end
         pop hl
         ld a,h                ; ligne suivante de l ecran
         add a,8
         ld h,a
         jr nc,rr_3
         ld a,l
         add a,64
         ld l,a
         ld a,h
         adc a,&C0
         ld h,a
rr_3
         djnz rr_1
         ret
rr_u
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
         ld a,(hl)
         and &F0
         ld (hl),a
         inc l
rr_end   ret

ob_scr                         ; DE = dessin  remplace le plan B a l ecran
         ld a,(r_w)            ; entree = fin - largeur x 9 octets
         ld l,a
         add a,a
         add a,a
         add a,a
         add a,l
         ld l,a
         ld h,0
         push de
         ex de,hl
         ld hl,os_end
         or a
         sbc hl,de
         ld (os_call+1),hl
         pop de
         ld a,(r_y)
         call getline
         ld a,(r_bx)
         add a,l
         ld l,a
         ld a,(r_h)
         ld b,a
os_1
         push hl
os_call  call os_end
         pop hl
         ld a,h                ; ligne suivante de l ecran
         add a,8
         ld h,a
         jr nc,os_3
         ld a,l
         add a,64
         ld l,a
         ld a,h
         adc a,&C0
         ld h,a
os_3
         djnz os_1
         ret
os_u
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         inc de
         inc l
os_end   ret

bh_scr                         ; miroir  remplace le plan B a l ecran
         ld a,(r_w)            ; entree = fin - largeur x 11 octets
         ld h,a
         add a,a
         ld l,a
         add a,a
         add a,a
         add a,l
         add a,h
         ld l,a
         ld h,0
         push de
         ex de,hl
         ld hl,hs_end
         or a
         sbc hl,de
         ld (hs_call+1),hl
         ld a,(r_adj)
         ld (hs_k+1),a
         pop de
         ld a,(r_y)
         call getline
         ld a,(r_bx)
         add a,l
         ld l,a
         exx
         ld a,(r_h)
         ld b,a
         exx
         ld b,REV/256
hs_1
         push hl
hs_call  call hs_end
         ld a,e
hs_k     add a,0
         ld e,a
         jr nc,hs_2
         inc d
hs_2
         pop hl
         ld a,h                ; ligne suivante de l ecran
         add a,8
         ld h,a
         jr nc,hs_3
         ld a,l
         add a,64
         ld l,a
         ld a,h
         adc a,&C0
         ld h,a
hs_3
         exx
         dec b
         exx
         jr nz,hs_1
         ret
hs_u
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         ld c,a
         ld a,(hl)
         and &F0
         or c
         ld (hl),a
         dec de
         inc l
hs_end   ret

grow_rg                        ; ajoute a la zone tout objet dont le nouveau rectangle la touche
gr_lp
         xor a
         ld (grow),a
         ld hl,RT
         ld c,1
         ld b,NOBJ
cp_j
         push bc
         push hl
         ld a,(rg_m)
         and c
         jr nz,cp_jn
         bit 0,(hl)            ; nouveau rectangle present
         jr z,cp_jn
         inc hl
         call isect
         jr nc,cp_jn
         pop hl
         push hl
         ld a,(rg_m)
         or c
         ld (rg_m),a
         push hl
         inc hl
         call add_rect
         pop hl
         bit 2,(hl)            ; s il change et n est pas encore traite  son ancien rectangle aussi
         jr z,cp_j1
         bit 1,(hl)
         jr z,cp_j1
         ld a,(asg_m)
         and c
         jr nz,cp_j1
         ld de,5
         add hl,de
         call add_rect
cp_j1
         ld a,1
         ld (grow),a
cp_jn
         pop hl
         ld de,9
         add hl,de
         pop bc
         sla c
         djnz cp_j
         ld a,(grow)
         or a
         jr nz,gr_lp
         ret

inv_cache                      ; caches des 2 emplacements vectoriels vides  A conserve
         push af
         ld a,255
         ld (cache0),a
         ld (cache1),a
         pop af
         ret

rg_clear                       ; zone vide
         ld a,255
         ld (rg_x1),a
         ld (rg_y1),a
         xor a
         ld (rg_x2),a
         ld (rg_y2),a
         ret

add_n_e                        ; HL = entree  ajoute le nouveau et l ancien rectangle
         bit 0,(hl)
         jr z,ane_1
         push hl
         inc hl
         call add_rect
         pop hl
ane_1
         bit 1,(hl)
         ret z
         ld de,5
         add hl,de
add_rect                       ; HL = X1 Y1 X2 Y2  agrandit la zone
         ld a,(rg_x1)
         cp (hl)
         jr c,ar_1
         ld a,(hl)
         ld (rg_x1),a
ar_1
         inc hl
         ld a,(rg_y1)
         cp (hl)
         jr c,ar_2
         ld a,(hl)
         ld (rg_y1),a
ar_2
         inc hl
         ld a,(rg_x2)
         cp (hl)
         jr nc,ar_3
         ld a,(hl)
         ld (rg_x2),a
ar_3
         inc hl
         ld a,(rg_y2)
         cp (hl)
         ret nc
         ld a,(hl)
         ld (rg_y2),a
         ret

isect                          ; HL = X1 Y1 X2 Y2  retenue si le rectangle touche la zone
         ld a,(rg_x2)
         cp (hl)
         jr c,is_no
         inc hl
         ld a,(rg_y2)
         cp (hl)
         jr c,is_no
         inc hl
         ld a,(rg_x1)
         ld e,a
         ld a,(hl)
         cp e
         jr c,is_no
         inc hl
         ld a,(rg_y1)
         ld e,a
         ld a,(hl)
         cp e
         jr c,is_no
         scf
         ret
is_no
         or a
         ret

build_rt                       ; table des rectangles  bit 0 nouveau  bit 1 ancien  bit 2 change
         ld hl,obj0
         ld (br_obj),hl
         ld hl,RT
         ld (br_rt),hl
         ld b,NOBJ
br_1
         push bc
         ld hl,(br_rt)
         ld (hl),0
         ld hl,(br_obj)
         ld de,ONON
         add hl,de
         ld a,(hl)
         or a
         jr z,br_2
         ld de,ONBX-ONON
         add hl,de
         ld de,(br_rt)
         inc de
         call rect_in
         ld hl,(br_rt)
         set 0,(hl)
br_2
         ld hl,(br_obj)
         ld de,OEON
         add hl,de
         ld a,(hl)
         or a
         jr z,br_3
         inc hl
         ld de,(br_rt)
         ld a,e
         add a,5
         ld e,a
         call rect_in
         ld hl,(br_rt)
         set 1,(hl)
br_3
         ld hl,(br_rt)
         ld a,(hl)
         or a
         jr z,br_4
         ld de,(br_obj)
         call same_spr
         jr z,br_4
         ld hl,(br_rt)
         set 2,(hl)
br_4
         ld hl,(br_rt)
         ld de,9
         add hl,de
         ld (br_rt),hl
         ld hl,(br_obj)
         ld de,OBJ_SIZE
         add hl,de
         ld (br_obj),hl
         pop bc
         djnz br_1
         ret

rect_in                        ; HL = X Y largeur hauteur  vers DE = X1 Y1 X2 Y2
         ld a,(hl)
         ld (de),a
         ld c,a
         inc hl
         inc de
         ld a,(hl)
         ld (de),a
         ld b,a
         inc hl
         inc de
         ld a,(hl)
         add a,c
         dec a
         ld (de),a
         inc hl
         inc de
         ld a,(hl)
         add a,b
         dec a
         ld (de),a
         ret

do_region                      ; compose la zone en cours
         ld a,(rg_x1)
         ld b,a
         ld a,(rg_x2)
         sub b
         inc a
         ld (rg_w),a
         cp 33
         jr nc,dr_big
         ld a,(rg_y1)
         ld b,a
         ld a,(rg_y2)
         sub b
         inc a
         ld (rg_h),a
         or a
         jr z,dr_big
         cp 129
         jr nc,dr_big
         call copy_in
         ld hl,obj0
         ld de,RT
         ld c,1
         ld b,NOBJ
dr_1
         push bc
         push hl
         push de
         ld a,(rg_m)
         and c
         jr z,dr_n
         ld a,(de)
         and 1
         call nz,draw_obj_buf
dr_n
         pop de
         ld hl,9
         add hl,de
         ex de,hl
         pop hl
         ld bc,OBJ_SIZE
         add hl,bc
         pop bc
         sla c
         djnz dr_1
         call copy_out
         jp plast_fix

dr_big                         ; zone trop grande  ancien et nouveau rectangle de chaque objet a part
         ld a,(in_big)
         or a
         ret nz
         inc a
         ld (in_big),a
         ld a,(rg_m)
         ld (big_m),a
         ld hl,RT
         ld c,1
         ld b,NOBJ
db_1
         push bc
         push hl
         ld a,(big_m)
         and c
         jr z,db_n
         bit 0,(hl)
         jr z,db_2
         push hl
         call rg_clear
         xor a
         ld (rg_m),a
         inc hl
         call add_rect
         call grow_rg
         call do_region
         pop hl
db_2
         bit 1,(hl)
         jr z,db_n
         call rg_clear
         xor a
         ld (rg_m),a
         ld de,5
         add hl,de
         call add_rect
         call grow_rg
         call do_region
db_n
         pop hl
         ld de,9
         add hl,de
         pop bc
         sla c
         djnz db_1
         xor a
         ld (in_big),a
         ret

draw_obj_buf                   ; HL = objet  dessin dans le tampon
         ld de,ONON
         add hl,de
         ld a,(hl)
         cp 2
         jr nz,dob_s
         inc hl                ; objet du moteur vectoriel
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         jp pts_buf
dob_s
         inc hl
         ld e,(hl)
         inc hl
         ld d,(hl)
         inc hl
         ld a,(hl)
         ld (r_bx),a
         inc hl
         ld a,(hl)
         ld (r_y),a
         inc hl
         ld a,(hl)
         ld (r_w),a
         inc hl
         ld a,(hl)
         ld (r_h),a
         inc hl
         ld a,(hl)
         ld (r_adj),a
         inc hl
         ld a,(hl)
         ld (r_adj+1),a
         inc hl
         ld a,(hl)
         or a
         jp nz,bh_buf
         jp ob_buf

buf_addr                       ; HL = tampon + (Y - Y1) x 32 + X - X1
         ld a,(rg_y1)
         ld l,a
         ld a,(r_y)
         sub l
         rrca
         rrca
         rrca
         ld l,a
         and &1F
         add a,BUF/256
         ld h,a
         ld a,l
         and &E0
         ld l,a
         ld a,(r_bx)
         push hl
         ld hl,rg_x1
         sub (hl)
         pop hl
         or l
         ld l,a
         ret

copy_in                        ; ecran vers tampon  plan B efface  boucle deroulee
         ld a,(rg_w)           ; entree = fin - largeur x 6 octets
         ld e,a
         add a,a
         add a,e
         add a,a
         ld e,a
         ld d,0
         ld hl,ci_end
         or a
         sbc hl,de
         ld (ci_call+1),hl
         ld a,(rg_y1)
         call getline
         ld a,(rg_x1)
         add a,l
         ld l,a
         ld de,BUF
         ld a,(rg_h)
         ld b,a
ci_1
         push hl
         push de
ci_call  call ci_end
         pop de
         pop hl
         ld a,e
         add a,32
         ld e,a
         jr nc,ci_2
         inc d
ci_2
         ld a,h                ; ligne suivante de l ecran
         add a,8
         ld h,a
         jr nc,ci_3
         ld a,l
         add a,64
         ld l,a
         ld a,h
         adc a,&C0
         ld h,a
ci_3
         djnz ci_1
         ret
ci_u
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
         ld a,(hl)
         and &F0
         ld (de),a
         inc l
         inc e
ci_end   ret

copy_out                       ; tampon vers ecran  boucle deroulee
         ld a,(rg_w)           ; entree = fin - largeur x 2 octets
         add a,a
         ld e,a
         ld d,0
         ld hl,co_end
         or a
         sbc hl,de
         ld (co_call+1),hl
         ld a,(rg_h)
         exx
         ld b,a
         exx
         ld a,(rg_y1)
         call getline
         ld a,(rg_x1)
         add a,l
         ld e,a
         ld d,h
         ld hl,BUF
co_1
         push hl
         push de
co_call  call co_end
         pop de
         pop hl
         ld a,l
         add a,32
         ld l,a
         jr nc,co_2
         inc h
co_2
         ld a,d                ; ligne suivante de l ecran
         add a,8
         ld d,a
         jr nc,co_3
         ld a,e
         add a,64
         ld e,a
         ld a,d
         adc a,&C0
         ld d,a
co_3
         exx
         dec b
         exx
         jr nz,co_1
         ret
co_u
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
co_end   ret

same_spr                       ; DE = objet  Z si le sprite n a pas change
         ld hl,OEON
         add hl,de
         ld a,(hl)
         cp 1
         ret nz
         ld hl,ONON
         add hl,de
         cp (hl)
         ret nz
         push de
         ld hl,OEBX            ; X Y largeur hauteur
         add hl,de
         ex de,hl
         ld hl,ONBX
         add hl,de
         ex de,hl
         ld b,4
ss_1
         ld a,(de)
         cp (hl)
         jr nz,ss_x
         inc hl
         inc de
         djnz ss_1
         pop de
         push de
         ld hl,OEPTR           ; adresse du dessin
         add hl,de
         ex de,hl
         ld hl,ONPTR
         add hl,de
         ex de,hl
         ld a,(de)
         cp (hl)
         jr nz,ss_x
         inc hl
         inc de
         ld a,(de)
         cp (hl)
         jr nz,ss_x
         pop de
         ld hl,OEHM
         add hl,de
         ld a,(hl)
         ld hl,ONHM
         add hl,de
         cp (hl)
         ret
ss_x
         pop de
         ret

ob_buf                         ; DE = dessin  vers le tampon  boucle deroulee
         ld a,(r_w)            ; entree = fin - largeur x 5 octets
         ld l,a
         add a,a
         add a,a
         add a,l
         ld l,a
         ld h,0
         push de
         ex de,hl
         ld hl,ob_end
         or a
         sbc hl,de
         ld (obb_call+1),hl
         pop de
         call buf_addr
         ld a,(r_h)
         ld b,a
obb_1
         push hl
obb_call call ob_end
         pop hl
         ld a,l
         add a,32
         ld l,a
         jr nc,obb_2
         inc h
obb_2
         djnz obb_1
         ret
ob_u
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
ob_end   ret

bh_buf                         ; miroir  octets lus a l envers et retournes  vers le tampon
         ld a,(r_w)            ; entree = fin - largeur x 7 octets
         ld l,a
         add a,a
         add a,a
         add a,a
         sub l
         ld l,a
         ld h,0
         push de
         ex de,hl
         ld hl,bh_end
         or a
         sbc hl,de
         ld (bhb_call+1),hl
         ld a,(r_adj)          ; correction en fin de ligne  0 ou 2 x largeur
         ld (bhb_k+1),a
         pop de
         call buf_addr
         exx
         ld a,(r_h)
         ld b,a
         exx
         ld b,REV/256
bhb_1
         push hl
bhb_call call bh_end
         ld a,e
bhb_k    add a,0
         ld e,a
         jr nc,bhb_2
         inc d
bhb_2
         pop hl
         ld a,l
         add a,32
         ld l,a
         jr nc,bhb_3
         inc h
bhb_3
         exx
         dec b
         exx
         jr nz,bhb_1
         ret
bh_u
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
         ld a,(de)
         ld c,a
         ld a,(bc)
         or (hl)
         ld (hl),a
         dec de
         inc l
bh_end   ret

vis_set                        ; A = forme a dessiner ou FF si cache
         ld a,(cur_isg)
         or a
         jr z,vs_p
         ld a,(cur_vis)
         or a
         jr z,vs_h
         ld a,(cur_st)         ; fantome absent ou en attente hors ecran
         cp 2
         jr c,vs_h
         ld a,6
         ret
vs_p
         ld a,(p_vis)
         or a
         jr z,vs_h
         ld a,(p_blink)
         or a
         jr z,vs_1
         ld a,(frame_cnt)
         and 4
         jr nz,vs_h
vs_1
         ld a,(p_form)
         or a
         ld a,5
         ret nz
         ld a,(m_scale)        ; plus grande taille dessinee inferieure ou egale
         or a
         jr z,vs_h
         ld c,a
         ld hl,scl_tab+4
         ld b,4
vs_2
         ld a,c
         cp (hl)
         jr nc,vs_3
         dec hl
         dec b
         jr nz,vs_2
vs_3
         ld a,b
         ret
vs_h
         ld a,&FF
         ret

calc_disp                      ; A = forme  remplit les champs prepares
         ld (c_set),a
         ld a,(cur_last)       ; direction stockee  miroir horizontal  miroir vertical
         ld bc,0
         ld e,0
         cp 2
         jr nz,cd_1
         ld c,1
         jr cd_4
cd_1
         cp 4
         jr nz,cd_2
         ld b,1
         jr cd_4
cd_2
         cp 8
         jr nz,cd_4
         ld b,1
         ld c,1
         ld e,1
cd_4
         ld a,b
         ld (c_sdir),a
         ld a,c
         ld (c_hm),a
         ld a,e
         ld (c_vm),a
         ld a,(c_set)          ; index = (forme x 2 + direction) x 4 + image
         add a,a
         ld hl,c_sdir
         add a,(hl)
         add a,a
         add a,a
         ld b,a
         ld a,(frame_cnt)
         bit 2,a
         jr nz,cd_5
         cpl
cd_5
         and 3
         ld c,a
         ld a,(cur_vis)        ; fantome fige  image 0
         cp 2
         ld a,c
         jr nz,cd_6
         xor a
cd_6
         add a,b
         ld l,a
         ld h,0
         add hl,hl
         ld de,SPR_PTRS
         add hl,de
         ld e,(hl)
         inc hl
         ld d,(hl)
         ld (c_blk),de
         ld a,(cur_xh)         ; X en pixels
         ld c,a
         ld b,XTAB0/256
         ld a,(cur_x)
         rla
         jr nc,cd_7
         ld b,XTAB1/256
cd_7
         ld a,(bc)
         cp 255
         ret z
         ld (c_px),a
         ld hl,(c_blk)
         ld a,(c_hm)
         or a
         jr nz,cd_hm
         ld b,(hl)             ; sans miroir  X gauche = X + OX  version = X AND 3
         ld a,(c_px)
         add a,b
         jr c,cd_8
         bit 7,b
         ret nz
cd_8
         ld b,a
         and 3
         ld (c_s),a
         jr cd_bx
cd_hm
         ld a,(hl)             ; miroir  X gauche = X - (OX + W - 1)
         inc hl
         inc hl
         inc hl
         add a,(hl)
         dec a
         ld b,a
         ld a,(c_px)
         sub b
         ret c
         ld b,a                ; version = (0 - W - K) AND 3
         and 3
         ld c,a
         ld a,(hl)
         add a,c
         neg
         and 3
         ld (c_s),a
cd_bx
         ld a,b
         srl a
         srl a
         ld (cur_nbx),a
         ld hl,(c_blk)         ; entree de la version  largeur et adresse
         ld de,4
         add hl,de
         ld a,(c_s)
         ld e,a
         add a,a
         add a,e
         ld e,a
         add hl,de
         ld a,(hl)
         ld (cur_nw),a
         inc hl
         ld e,(hl)
         inc hl
         ld d,(hl)
         ld (cur_nptr),de
         ld a,(cur_yh)         ; Y en pixels
         ld c,a
         ld b,YTAB0/256
         ld a,(cur_y)
         rla
         jr nc,cd_9
         ld b,YTAB1/256
cd_9
         ld a,(bc)
         cp 255
         ret z
         ld d,a
         ld hl,(c_blk)
         inc hl
         ld a,(c_vm)
         or a
         jr nz,cd_vm
         ld b,(hl)             ; Y haut = Y + OY
         ld a,d
         add a,b
         jr c,cd_10
         bit 7,b
         ret nz
         jr cd_10
cd_vm
         ld a,(hl)             ; miroir vertical  Y haut = Y - (OY + H - 1)
         inc hl
         add a,(hl)
         dec a
         ld b,a
         ld a,d
         sub b
         ret c
cd_10
         ld (cur_ny),a
         ld b,a
         ld hl,(c_blk)
         inc hl
         inc hl
         ld a,(hl)             ; H
         ld (cur_nh),a
         add a,b
         ret c                 ; hors ecran en bas
         ld a,(cur_nw)
         ld b,a
         ld a,(cur_nbx)
         add a,b
         cp 65
         ret nc                ; hors ecran a droite
         ld hl,(cur_nptr)
         ld a,(c_vm)           ; miroir vertical  depart sur la derniere ligne
         or a
         jr z,cd_13
         ld a,(cur_nh)
         dec a
         jr z,cd_13
         ld b,a
         ld a,(cur_nw)
         ld e,a
         ld d,0
cd_v1
         add hl,de
         djnz cd_v1
cd_13
         ld de,0               ; correction de fin de ligne
         ld a,(c_hm)
         or a
         jr z,cd_14
         ld a,(cur_nw)         ; miroir  depart sur le dernier octet  correction 2 x largeur
         dec a
         ld e,a
         add hl,de
         ld a,(c_vm)
         or a
         ld de,0
         jr nz,cd_14
         ld a,(cur_nw)
         add a,a
         ld e,a
cd_14
         ld (cur_nptr),hl
         ld (cur_nadj),de
         ld a,(c_hm)
         ld (cur_nhm),a
         ld a,1
         ld (cur_non),a
         ret

dir_index
         cp 1
         jr nz,di_1
         xor a
         ret
di_1
         cp 2
         jr nz,di_2
         ld a,1
         ret
di_2
         cp 4
         ld a,2
         ret z
         ld a,3
         ret

; ============================================================
; Construction de la table des 256 lignes
; ============================================================
make_table
         ld hl,&C000
         ld de,TBL_LO          ; E sert de compteur Y
mt_lp
         ld a,l
         ld (de),a
         inc d
         ld a,h
         ld (de),a
         dec d
         ld a,h                ; ligne suivante  H plus 8
         add a,8
         ld h,a
         jr nc,mt_nx
         ld a,l                ; debordement  rangee suivante
         add a,&40
         ld l,a
         ld a,h
         adc a,&C0
         ld h,a
mt_nx
         inc e
         jr nz,mt_lp
         ret

; ============================================================
; GETLINE  entree A = Y  sortie HL = adresse ecran  detruit A
; ============================================================
getline
         ld l,a
         ld h,TBL_LO/256
         ld a,(hl)
         inc h
         ld h,(hl)
         ld l,a
         ret

; ============================================================
; PLOT  D = X  E = Y  C = stylo 0 a 3  ne detruit que A
; ============================================================
plot                           ; D = X  E = Y  C = stylo 0 ou 1  plan A seulement
         push bc
         push de
         push hl
         ld a,d
         and 3
         ld b,a
         ld a,c
         add a,a
         add a,a
         or b
         ld c,a
         ld hl,clr_tab
         ld a,l
         add a,b
         ld l,a
         ld a,h
         adc a,0
         ld h,a
         ld b,(hl)
         ld hl,pix_tab
         ld a,l
         add a,c
         ld l,a
         ld a,h
         adc a,0
         ld h,a
         ld c,(hl)
         ld a,e
         call getline
         ld a,d
         srl a
         srl a
         add a,l
         ld l,a
         ld a,(hl)
         and b
         or c
         ld (hl),a
         pop hl
         pop de
         pop bc
         ret

; ============================================================
; Trace du labyrinthe  murs epais de 2 pixels  billets 2 x 2
; ============================================================
draw_maze
         ld hl,hseg_tab        ; murs horizontaux  X1 X2 Y
dm_h
         ld a,(hl)
         cp 255
         jr z,dm_v0
         ld d,a
         inc hl
         ld a,(hl)
         ld (tmp_end),a
         inc hl
         ld e,(hl)
         inc hl
         ld c,1
dm_h1
         call plot
         inc e
         call plot
         dec e
         ld a,(tmp_end)
         cp d
         jr z,dm_h
         inc d
         jr dm_h1

dm_v0
         ld hl,vseg_tab        ; murs verticaux  X Y1 Y2
dm_v
         ld a,(hl)
         cp 255
         jr z,dm_m0
         ld d,a
         inc hl
         ld e,(hl)
         inc hl
         ld a,(hl)
         ld (tmp_end),a
         inc hl
         ld c,1
dm_v1
         call plot
         inc d
         call plot
         dec d
         ld a,(tmp_end)
         cp e
         jr z,dm_v
         inc e
         jr dm_v1

dm_m0
         ret                   ; billets dessines a part depuis la grille

; ============================================================
; Attente  au moins FPSDIV VBL depuis le dernier passage
; A = nombre de VBL ecoulees  limite a MAXSTEP
; ============================================================
wait_frames
         ld a,(vbl_cnt)
         cp FPSDIV
         jr c,wait_frames
         di
         ld a,(vbl_cnt)
         ld b,a
         xor a
         ld (vbl_cnt),a
         ei
         ld a,b
         cp MAXSTEP+1
         ret c
         ld a,MAXSTEP
         ret

; ============================================================
; Donnees
; ============================================================
; ---- position depuis la case  routine 0B76 ----
set_from_cell
         ld a,(cur_col)
         add a,a
         add a,a
         add a,a
         sub 56
         ld (cur_x+1),a
         xor a
         ld (cur_x),a
         ld a,(cur_pos)
         add a,a
         add a,a
         add a,a
         sub 72
         neg
         ld (cur_y+1),a
         xor a
         ld (cur_y),a
         ret

; ---- vitesse depuis la direction  routine 0BD5 ----
set_vel
         ld hl,0
         ld (cur_vx),hl
         ld (cur_vy),hl
         ld a,(cur_dir)
         bit 3,a
         jr z,sv_1
         ld hl,&0080           ; haut
         ld (cur_vy),hl
         ret
sv_1
         bit 2,a
         jr z,sv_2
         ld hl,&FF80           ; bas
         ld (cur_vy),hl
         ret
sv_2
         bit 1,a
         jr z,sv_3
         ld hl,&FF80           ; gauche
         ld (cur_vx),hl
         ret
sv_3
         bit 0,a
         ret z
         ld hl,&0080           ; droite
         ld (cur_vx),hl
         ret

; ---- avance d une image  routine 0B8C ----
move
         xor a
         ld (cur_node),a
         ld a,(cur_isg)        ; fantomes ralentis en mode puissance  une image sur deux
         or a
         jr z,mv_0
         ld a,(slow)
         or a
         jr z,mv_0
         ld a,(frame_cnt)
         and 1
         ret z
mv_0
         ld hl,(cur_x)
         ld de,(cur_vx)
         add hl,de
         ld (cur_x),hl
         ld a,h
         add a,56
         ld b,a
         and 7
         jr nz,mv_1
         ld a,b
         srl a
         srl a
         srl a
         ld (cur_col),a
mv_1
         ld hl,(cur_y)
         ld de,(cur_vy)
         add hl,de
         ld (cur_y),hl
         ld a,h
         neg
         add a,72
         ld b,a
         and 7
         jr nz,mv_2
         ld a,b
         srl a
         srl a
         srl a
         ld (cur_pos),a
mv_2
         ld a,(cur_x)           ; noeud si les deux positions sont pile sur le treillis
         or a
         ret nz
         ld a,(cur_x+1)
         and 7
         ret nz
         ld a,(cur_y)
         or a
         ret nz
         ld a,(cur_y+1)
         and 7
         ret nz
         ld a,&FF
         ld (cur_node),a
         ret

; ============================================================
; Directions permises pour la case du joueur  routine 0754
; sortie A = bits 8 haut 4 bas 2 gauche 1 droite
; ============================================================
allowed
         call base_dirs
         ld (al_res),a
         ld a,(state)          ; portes actives hors mode puissance
         cp S_NORMAL
         jr z,al_d
         ld a,(f_c7)
         or a
         jr z,al_o
al_d
         call door_chk
al_o
         ld hl,ovr_tab
         ld b,13
al_o1
         ld a,(cur_col)
         cp (hl)
         jr nz,al_o2
         inc hl
         ld a,(cur_pos)
         cp (hl)
         jr nz,al_o3
         inc hl
         ld a,(hl)
         ld (al_res),a
         ret
al_o2
         inc hl
al_o3
         inc hl
         inc hl
         djnz al_o1
         ld a,(al_res)
         ret

; ---- table 0EEC avec symetrie gauche droite  routine 0AC9 ----
base_dirs
         ld a,(cur_col)
         or a
         jr z,bd_0
         cp 14
         jr nc,bd_0
         ld a,(cur_pos)
         or a
         jr z,bd_0
         cp 19
         jr nc,bd_0
         ld a,(cur_col)
         dec a
         ld c,0
         cp 7
         jr c,bd_1
         ld b,a                ; colonnes de droite  miroir
         ld a,12
         sub b
         ld c,1
bd_1
         ld l,a                ; HL = colonne x 9
         ld h,0
         add hl,hl
         add hl,hl
         add hl,hl
         ld e,a
         ld d,0
         add hl,de
         ld de,dir_tab
         add hl,de
         ld a,(cur_pos)
         dec a
         ld b,a
         srl a
         ld e,a
         ld d,0
         add hl,de
         ld a,(hl)
         bit 0,b
         jr nz,bd_2
         srl a
         srl a
         srl a
         srl a
bd_2
         and &0F
         ld b,a
         ld a,c
         or a
         ld a,b
         ret z
         and 3                 ; miroir  echange gauche et droite
         ld a,b
         ret z
         and 3
         cp 3
         ld a,b
         ret z
         and 3
         xor 3
         ld c,a
         ld a,b
         and &0C
         or c
         ret
bd_0
         xor a
         ret

; ---- portes des coins  routine 07DB ----
door_chk
         ld hl,door_tab
         ld b,8
dc_1
         ld a,(doors)
         and (hl)
         jr z,dc_n
         inc hl
         ld a,(cur_col)
         cp (hl)
         jr nz,dc_n1
         inc hl
         ld a,(cur_pos)
         cp (hl)
         jr nz,dc_n2
         inc hl
         ld a,(hl)
         bit 7,a
         jr z,dc_set
         push af               ; coin atteint  mode puissance
         dec hl
         dec hl
         dec hl
         ld a,(hl)
         cpl
         ld c,a
         ld a,(doors)
         and c
         or &F0
         ld (doors),a
         ld (f_c7),a
         pop af
         push af
         and &0F
         ld (f_cb),a
         pop af
dc_set
         ld (al_res),a
         ret
dc_n
         inc hl
dc_n1
         inc hl
dc_n2
         inc hl
         inc hl
         djnz dc_1
         ret

; ============================================================
; Mise a jour du joueur  routine 0D73
; ============================================================
cur_update
         call move
         ld a,(cur_dir)
         or a
         jr nz,pu_mv
         ld a,(in_ac)          ; arrete  attend une direction permise
         or a
         ret z
         call allowed
         ld b,a
         ld a,(in_ac)
         and b
         ret z
         call set_vel
         ld a,(in_ac)
         ld (cur_dir),a
         ld (cur_last),a
         ret
pu_mv
         ld a,(cur_node)
         or a
         jr nz,pu_node
         ld a,(in_ac)          ; entre deux noeuds  demi tour possible
         ld b,a
         ld a,(cur_dir)
         add a,b
         cp &0C
         jr nz,pu_r1
         ld a,(cur_vy+1)
         cpl
         ld (cur_vy+1),a
         ld a,b
         ld (cur_dir),a
         ld (cur_last),a
pu_r1
         cp 3
         ret nz
         ld a,(cur_vx+1)
         cpl
         ld (cur_vx+1),a
         ld a,b
         ld (cur_dir),a
         ld (cur_last),a
         ret
pu_node
         ld a,(in_ad)
         or a
         jr nz,pu_ad
         call allowed          ; pas de virage en attente
         ld b,a
         ld a,(cur_dir)
         and b
         ret nz
pu_stop
         xor a
         ld (cur_dir),a
         ld hl,0
         ld (cur_vx),hl
         ld (cur_vy),hl
         ret
pu_ad
         call allowed          ; virage en attente
         ld b,a
         ld a,(in_ad)
         and b
         jr z,pu_ad2
         ld (cur_dir),a
         ld (cur_last),a
         xor a
         ld (in_ad),a
         jp set_vel
pu_ad2
         ld a,(cur_dir)
         and b
         ret nz
         jr pu_stop

; ---- tunnels  routine 07A1 ----
tunnel
         ld a,(cur_node)
         or a
         ret z
         ld hl,tun_tab
         ld b,4
tu_1
         ld a,(cur_col)
         cp (hl)
         jr nz,tu_n
         inc hl
         ld a,(cur_pos)
         cp (hl)
         jr nz,tu_n1
         inc hl
         ld a,(cur_dir)
         and (hl)
         jr z,tu_n2
         inc hl
         ld a,(hl)
         ld (cur_col),a
         inc hl
         ld a,(hl)
         ld (cur_pos),a
         jp set_from_cell
tu_n
         inc hl
tu_n1
         inc hl
tu_n2
         inc hl
         inc hl
         inc hl
         djnz tu_1
         ret

; ---- porte refermee derriere le joueur  routine 083B ----
door_close
         ld a,(f_c7)
         or a
         ret z
         ld hl,dcl_tab
         ld b,4
         ld c,0
dl_1
         ld a,(cur_col)
         cp (hl)
         jr nz,dl_n
         inc hl
         ld a,(cur_pos)
         cp (hl)
         jr nz,dl_n1
         xor a
         ld (f_c7),a
         ld a,c
         add a,a
         add a,a
         ld e,a
         ld d,0
         ld hl,door_walls
         add hl,de
         jp draw_seg
dl_n
         inc hl
dl_n1
         inc hl
         inc c
         djnz dl_1
         ret

draw_seg                       ; HL = type puis 3 valeurs
         ld a,(hl)
         inc hl
         or a
         jr nz,ds_h
         ld d,(hl)
         inc hl
         ld e,(hl)
         inc hl
         ld a,(hl)
         ld (tmp_end),a
         ld c,1
ds_v
         call plot
         inc d
         call plot
         dec d
         ld a,(tmp_end)
         cp e
         ret z
         inc e
         jr ds_v
ds_h
         ld d,(hl)
         inc hl
         ld a,(hl)
         ld (tmp_end),a
         inc hl
         ld e,(hl)
         ld c,1
ds_h1
         call plot
         inc e
         call plot
         dec e
         ld a,(tmp_end)
         cp d
         ret z
         inc d
         jr ds_h1

; ---- billets  routine 0B0B ----
pickup
         ld a,(cur_col)
         or a
         ret z
         cp 14
         ret nc
         dec a
         ld l,a                ; HL = colonne x 19 + case
         ld h,0
         ld e,l
         ld d,h
         add hl,hl
         ld c,l
         ld b,h
         add hl,hl
         add hl,hl
         add hl,hl
         add hl,bc
         add hl,de
         ld a,(cur_pos)
         ld e,a
         ld d,0
         add hl,de
         ld de,money_grid
         add hl,de
         ld a,(hl)
         or a
         ret z
         ld (hl),0
         ld hl,remaining
         dec (hl)
         ld a,(cur_col)         ; efface le billet a l ecran
         dec a
         ld b,a
         add a,a
         add a,b
         add a,a
         add a,a
         add a,56
         ld d,a
         ld a,(cur_pos)
         ld b,a
         add a,a
         add a,b
         add a,a
         add a,a
         add a,20
         ld e,a
         ld c,0                ; efface dans le decor et a l ecran
         call plot
         inc d
         call plot
         inc e
         call plot
         dec d
         call plot
         ld bc,&0401           ; 10 points par billet
         call add_score
         ld a,1                ; bruitage du billet
         ld (fx_req),a
         ld a,(state)          ; en mode puissance le sac ne grossit pas
         cp S_NORMAL
         ret nz
         ld hl,m_cnt
         inc (hl)
         ld a,(hl)
         ld hl,(thr_ptr)
         ld de,grow_scl
         ld b,4
pk_1
         cp (hl)
         jr z,pk_2
         inc hl
         inc de
         djnz pk_1
         ret
pk_2
         ld a,(de)
         ld (m_scale),a
         ld a,4                ; bruitage du sac qui grossit
         ld (fx_req),a
         ret

; ============================================================
; Lecture joystick 0 et fleches  une seule direction a la fois
; comme sur l original ou les diagonales sont ignorees
; ============================================================
read_input
         ld bc,&F40E
         out (c),c
         ld bc,&F6C0
         out (c),c
         ld bc,&F600
         out (c),c
         ld bc,&F792
         out (c),c
         ld bc,&F649           ; ligne 9  joystick 0
         out (c),c
         ld b,&F4
         in a,(c)
         cpl
         ld d,a
         ld bc,&F640           ; ligne 0  fleches haut droite bas
         out (c),c
         ld b,&F4
         in a,(c)
         cpl
         ld e,a
         ld bc,&F641           ; ligne 1  fleche gauche
         out (c),c
         ld b,&F4
         in a,(c)
         cpl
         ld h,a
         ld bc,&F782
         out (c),c
         ld bc,&F600
         out (c),c
         ld l,0
         bit 0,d
         jr z,ri_1
         set 3,l
ri_1
         bit 1,d
         jr z,ri_2
         set 2,l
ri_2
         bit 2,d
         jr z,ri_3
         set 1,l
ri_3
         bit 3,d
         jr z,ri_4
         set 0,l
ri_4
         bit 0,e
         jr z,ri_5
         set 3,l
ri_5
         bit 2,e
         jr z,ri_6
         set 2,l
ri_6
         bit 1,e
         jr z,ri_7
         set 0,l
ri_7
         bit 0,h
         jr z,ri_8
         set 1,l
ri_8
         ld a,l
         or a
         jr z,ri_s
         ld b,a
         dec a
         and b
         ld a,b
         jr z,ri_s
         xor a
ri_s
         ld (in_ac),a
         or a
         ret z
         ld (in_ad),a          ; virage memorise
         ret

; ---- routine 0A43  pas de commande pendant la sortie du coin ----
input_post
         ld a,(f_c7)
         or a
         ret z
         xor a
         ld (in_ac),a
         ld hl,(pl_obj)
         ld de,OLAST
         add hl,de
         ld a,(hl)
         and 3
         ld a,(in_ad)
         jr z,ip_1
         and &0C
         jr ip_2
ip_1
         and 3
ip_2
         ld (in_ad),a
         ret

palette
         defb &00,&54          ; stylo 0 noir
         defb &01,&4B          ; stylo 1 blanc  murs billets et score
         defb &02,&4B          ; stylo 2 blanc  sprite sur fond noir  billets
         defb &03,&4B          ; stylo 3 blanc  sprite sur mur ou billet
         defb &10,&54          ; bordure noire

crtc_tab
         defb 1,32             ; colonnes affichees
         defb 2,42             ; position synchro horizontale
         defb 6,32             ; rangees affichees
         defb 7,34             ; position synchro verticale
         defb 12,&30           ; ecran en &C000 sur 16 Ko
         defb 13,0

clr_tab                        ; masque pour effacer le pixel 0 1 2 3 du plan A
         defb &7F,&BF,&DF,&EF
pix_tab                        ; stylo x 4 + pixel
         defb &00,&00,&00,&00
         defb &80,&40,&20,&10
         defb &08,&04,&02,&01
         defb &88,&44,&22,&11

tmp_end  defb 0

front_tab                      ; ROM 03BD  point avant selon la direction  X Y
         defb 3,0,&FD,0,0,&FD,0,0,0,3
blank14  defs 14,0

hseg_tab                 ; murs horizontaux  X1 X2 Y
         defb 141,213,22
         defb 44,117,22
         defb 189,213,46
         defb 93,165,46
         defb 45,69,46
         defb 153,189,70
         defb 69,105,70
         defb 189,213,94
         defb 116,141,94
         defb 45,69,94
         defb 189,213,166
         defb 116,141,166
         defb 45,69,166
         defb 153,189,190
         defb 69,105,190
         defb 209,213,214
         defb 189,196,214
         defb 93,165,214
         defb 65,69,214
         defb 45,52,214
         defb 141,213,238
         defb 44,117,238
         defb 255

vseg_tab                 ; murs verticaux  X Y1 Y2
         defb 68,22,26
         defb 68,38,47
         defb 68,118,141
         defb 68,214,239
         defb 92,94,117
         defb 92,142,167
         defb 116,94,117
         defb 116,142,167
         defb 128,46,57
         defb 128,82,92
         defb 128,190,215
         defb 140,94,117
         defb 140,142,167
         defb 164,94,117
         defb 164,142,167
         defb 188,22,26
         defb 188,38,47
         defb 188,118,141
         defb 188,214,239
         defb 44,22,117
         defb 44,142,239
         defb 212,22,117
         defb 212,142,239
         defb 255


gh_init                        ; par fantome  4 preferences ROM 0300 puis X Y direction ROM 0334
         defb &08,&02,&04,&01,&50,&00,&00,&00,&02
         defb &01,&04,&08,&02,&B0,&00,&00,&00,&01
         defb &04,&01,&02,&08,&00,&00,&70,&00,&04
         defb &02,&08,&04,&01,&00,&00,&90,&00,&08

dir_tab                 ; ROM 0EEC  directions permises  7 colonnes x 9 octets  2 cases par octet
         defb &00,&5C,&90,&5C,&CC,&90,&5C,&9C,&00
         defb &30,&30,&30,&30,&00,&30,&30,&30,&00
         defb &5C,&B0,&7C,&EC,&DC,&EC,&B0,&7C,&90
         defb &30,&30,&30,&00,&30,&00,&30,&30,&30
         defb &30,&30,&7C,&CC,&EC,&CC,&B0,&30,&30
         defb &30,&6D,&A0,&00,&00,&00,&7C,&A0,&30
         defb &30,&03,&00,&00,&00,&00,&30,&00,&30

ovr_tab                 ; ROM 077A  cases speciales  colonne case directions
         defb &08,&09,&03
         defb &06,&09,&03
         defb &07,&09,&03
         defb &09,&09,&0F
         defb &05,&09,&0F
         defb &07,&00,&0C
         defb &07,&01,&0B
         defb &07,&12,&0C
         defb &07,&11,&07
         defb &00,&09,&03
         defb &01,&09,&0E
         defb &0E,&09,&03
         defb &0D,&09,&0D

door_tab                 ; ROM 081B  portes des coins  masque colonne case directions
         defb &81,&01,&01,&81
         defb &01,&03,&01,&07
         defb &82,&0D,&01,&82
         defb &02,&0B,&01,&07
         defb &88,&0D,&11,&88
         defb &08,&0D,&0F,&0E
         defb &84,&01,&11,&88
         defb &04,&01,&0F,&0D

tun_tab                 ; ROM 07C7  tunnels  colonne case sens nouvelle colonne nouvelle case
         defb &07,&00,&08,&07,&12
         defb &07,&12,&04,&07,&00
         defb &00,&09,&02,&0E,&09
         defb &0E,&09,&01,&00,&09

dcl_tab                 ; ROM 0861  cases ou la porte se referme
         defb 3,1,11,1,1,15,13,15

grow_all                ; ROM 0735  nombre de billets pour grossir  4 groupes de manches
         defb 8,16,24,32
         defb 6,12,18,24
         defb 4,8,12,16
         defb 2,4,6,8

grow_scl                ; ROM 0731  tailles du sac
         defb 8,10,13,16

scl_tab
         defb 6,8,10,13,16

money_rom                      ; grille d origine des billets 13 x 19
         defb 0,0,0,1,1,1,0,1,1,1,1,1,0,1,1,1,0,0,0
         defb 0,0,0,1,0,1,0,1,0,0,0,1,0,1,0,1,0,0,0
         defb 0,1,1,1,0,1,1,1,1,1,1,1,1,1,0,1,1,1,0
         defb 0,1,0,1,0,1,0,0,0,1,0,0,0,1,0,1,0,1,0
         defb 0,1,0,1,0,1,1,1,1,1,1,1,1,1,0,1,0,1,0
         defb 0,1,0,1,1,1,0,0,0,0,0,0,0,1,1,1,0,1,0
         defb 0,1,0,0,1,0,0,0,0,0,0,0,0,1,0,0,0,1,0
         defb 0,1,0,1,1,1,0,0,0,0,0,0,0,1,1,1,0,1,0
         defb 0,1,0,1,0,1,1,1,1,1,1,1,1,1,0,1,0,1,0
         defb 0,1,0,1,0,1,0,0,0,1,0,0,0,1,0,1,0,1,0
         defb 0,1,1,1,0,1,1,1,1,1,1,1,1,1,0,1,1,1,0
         defb 0,0,0,1,0,1,0,1,0,0,0,1,0,1,0,1,0,0,0
         defb 0,0,0,1,1,1,0,1,1,1,1,1,0,1,1,1,0,0,0

font                           ; chiffres 0 a 9  2 octets x 7 lignes  stylo 1
         defb &70,&00,&80,&80,&90,&80,&A0,&80,&C0,&80,&80,&80,&70,&00
         defb &20,&00,&60,&00,&20,&00,&20,&00,&20,&00,&20,&00,&70,&00
         defb &70,&00,&80,&80,&00,&80,&10,&00,&20,&00,&40,&00,&F0,&80
         defb &F0,&80,&10,&00,&20,&00,&10,&00,&00,&80,&80,&80,&70,&00
         defb &10,&00,&30,&00,&50,&00,&90,&00,&F0,&80,&10,&00,&10,&00
         defb &F0,&80,&80,&00,&F0,&00,&00,&80,&00,&80,&80,&80,&70,&00
         defb &30,&00,&40,&00,&80,&00,&F0,&00,&80,&80,&80,&80,&70,&00
         defb &F0,&80,&00,&80,&10,&00,&20,&00,&40,&00,&40,&00,&40,&00
         defb &70,&00,&80,&80,&80,&80,&70,&00,&80,&80,&80,&80,&70,&00
         defb &70,&00,&80,&80,&80,&80,&70,&80,&00,&80,&10,&00,&60,&00

door_walls                     ; type 0 vertical X Y1 Y2  type 1 horizontal X1 X2 Y
         defb 0,68,26,38
         defb 0,188,26,38
         defb 1,53,64,214
         defb 1,197,208,214

; ============================================================
; Moteur vectoriel  dessine une forme de la ROM a n importe quelle echelle
; utilise pendant les pauses  fantome aspire  mort  depot au coffre
; entree  v_shape 0 aspirateur 1 puissance 2 fantome
;         v_dir 0 a 3  v_frame 0 a 3  v_scale  v_cx v_cy centre en pixels
; sortie  liste de points en PTS  nombre en v_n  rectangle englobant
; ============================================================
rast
         xor a
         ld (v_n),a
         ld a,255
         ld (v_minx),a
         ld (v_miny),a
         xor a
         ld (v_maxx),a
         ld (v_maxy),a
         ld hl,(v_buf)         ; le premier octet du tampon recevra le nombre de points
         inc hl
         ld (v_ptr),hl
         ld a,(v_scale)        ; facteur d echelle
         ld e,a
         ld d,0
         ld hl,fac_tab
         add hl,de
         ld a,(hl)
         ld (v_fac),a
         ld hl,v_lfac          ; table deja faite pour ce facteur
         cp (hl)
         jr z,mt_2
         ld (hl),a
         ld l,a                ; table des produits  les coordonnees ROM sont des multiples de 4
         ld h,0
         add hl,hl
         add hl,hl
         ld (v_st4),hl
         ld de,0
         ld hl,MULT
         ld b,17
mt_1
         ld (hl),e
         inc hl
         ld (hl),d
         inc hl
         push hl
         ld hl,(v_st4)
         add hl,de
         ex de,hl
         pop hl
         djnz mt_1
mt_2
         ld a,(v_cx)           ; position de depart = centre
         ld (v_px+1),a
         ld a,128
         ld (v_px),a
         ld a,(v_cy)
         ld (v_py+1),a
         ld a,128
         ld (v_py),a
         ld a,(v_shape)        ; nombre de couples et adresses selon la forme
         or a
         jr nz,rs_1
         ld a,11
         ld hl,vl_vac
         jr rs_2
rs_1
         cp 1
         jr nz,rs_3
         ld a,10
         ld hl,vl_pow
rs_2
         ld (v_cnt),a          ; forme en deux listes  Y communs puis X par image
         ld (v_ybase),hl
         ld e,a
         ld d,0
         add hl,de             ; X de l image 0
         ld a,(v_frame)
         ld b,a
         inc b
rs_2b
         dec b
         jr z,rs_2c
         add hl,de
         jr rs_2b
rs_2c
         ld (v_xbase),hl
         ld a,1
         ld (v_step),a
         jr rs_4
rs_3
         ld a,9                ; fantome en couples Y X
         ld (v_cnt),a
         ld hl,vl_gho
         ld de,18
         ld a,(v_frame)
         ld b,a
         inc b
rs_3b
         dec b
         jr z,rs_3c
         add hl,de
         jr rs_3b
rs_3c
         ld (v_ybase),hl
         inc hl
         ld (v_xbase),hl
         ld a,2
         ld (v_step),a
rs_4
         xor a
         ld (v_i),a
rs_loop
         ld hl,(v_ybase)       ; lecture du couple numero v_i
         ld a,(v_i)
         ld e,a
         ld d,0
         ld a,(v_step)
         cp 2
         jr nz,rs_5
         sla e
rs_5
         add hl,de
         ld a,(hl)
         ld (v_vy),a
         ld hl,(v_xbase)
         add hl,de
         ld a,(hl)
         ld (v_vx),a
         ld a,(v_dir)          ; rotation selon la direction  comme 08BB 08D0 08DD
         or a
         jr z,rs_r
         cp 1
         jr nz,rs_d2
         ld a,(v_vx)           ; gauche  X oppose
         neg
         ld (v_vx),a
         jr rs_r
rs_d2
         ld a,(v_vx)
         ld b,a
         ld a,(v_vy)
         ld c,a
         ld a,(v_dir)
         cp 2
         jr nz,rs_d3
         ld a,b                ; bas  Y = moins X  X = Y
         neg
         ld (v_vy),a
         ld a,c
         ld (v_vx),a
         jr rs_r
rs_d3
         ld a,b                ; haut  Y = X  X = moins Y
         ld (v_vy),a
         ld a,c
         neg
         ld (v_vx),a
rs_r
         ld a,(v_fac)          ; deplacement en pixels x 256
         ld c,a
         ld a,(v_vx)
         call mul_sv
         ld (v_dx),hl
         ld a,(v_fac)
         ld c,a
         ld a,(v_vy)
         neg                   ; Y vers le bas sur le CPC
         call mul_sv
         ld (v_dy),hl
         ld a,(v_i)
         or a
         jr nz,rs_line
         ld hl,(v_px)          ; premier couple  simple deplacement
         ld de,(v_dx)
         add hl,de
         ld (v_px),hl
         ld hl,(v_py)
         ld de,(v_dy)
         add hl,de
         ld (v_py),hl
         call add_pt
         jr rs_next
rs_line
         ld a,(v_dx+1)         ; longueur en pixels  la plus grande des deux
         bit 7,a
         jr z,rl_1
         neg
rl_1
         ld c,a
         ld a,(v_dy+1)
         bit 7,a
         jr z,rl_2
         neg
rl_2
         cp c
         jr nc,rl_3
         ld a,c
rl_3
         ld c,1                ; C = decalage  B = nombre de pas 2 4 8 ou 16
         ld b,2
         cp 2
         jr c,rl_4
         inc c
         ld b,4
         cp 4
         jr c,rl_4
         inc c
         ld b,8
         cp 8
         jr c,rl_4
         inc c
         ld b,16
rl_4
         push bc
         ld hl,(v_dx)          ; pas = deplacement divise par le nombre de pas
         call sra_c
         ld (v_dx),hl
         pop bc
         push bc
         ld hl,(v_dy)
         call sra_c
         ld (v_dy),hl
         pop bc
         exx                   ; Y dans les registres secondaires
         ld hl,(v_py)
         ld de,(v_dy)
         ld bc,(v_ptr)
         exx
         ld hl,(v_px)
         ld de,(v_dx)
rs_l1
         add hl,de             ; boucle rapide  X puis Y puis rangement
         ld a,h
         exx
         add hl,de
         ld (bc),a
         inc bc
         ld a,h
         ld (bc),a
         inc bc
         exx
         djnz rs_l1
         ld (v_px),hl
         exx
         ld (v_py),hl
         ld (v_ptr),bc
         exx
         ld a,(v_px+1)         ; extremite du trait pour le rectangle
         ld d,a
         ld a,(v_py+1)
         ld e,a
         call bb_upd
rs_next
         ld hl,v_i
         inc (hl)
         ld a,(v_cnt)
         cp (hl)
         jp nz,rs_loop
         ld hl,(v_ptr)         ; nombre de points
         ld de,(v_buf)
         inc de
         or a
         sbc hl,de
         srl h
         rr l
         ld a,l
         ld hl,(v_buf)
         ld (hl),a
         ret

sra_c                          ; HL decale a droite de C avec signe
         sra h
         rr l
         dec c
         jr nz,sra_c
         ret

mul_sv                         ; HL = A signe x facteur  par la table  A multiple de 4
         ld b,a
         bit 7,a
         jr z,mv_s1
         neg
mv_s1
         rrca
         rrca
         and &3F
         add a,a
         ld e,a
         ld d,0
         ld hl,MULT
         add hl,de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         bit 7,b
         ret z
         ld a,l
         cpl
         ld l,a
         ld a,h
         cpl
         ld h,a
         inc hl
         ret

add_pt                         ; ajoute le point arrondi a la liste
         ld a,(v_px+1)
         ld d,a
         ld a,(v_py+1)
         ld e,a
         ld hl,(v_ptr)
         ld (hl),d
         inc hl
         ld (hl),e
         inc hl
         ld (v_ptr),hl
bb_upd                         ; D = X  E = Y  agrandit le rectangle
         ld a,(v_minx)
         cp d
         jr c,ap_1
         ld a,d
         ld (v_minx),a
ap_1
         ld a,(v_maxx)
         cp d
         jr nc,ap_2
         ld a,d
         ld (v_maxx),a
ap_2
         ld a,(v_miny)
         cp e
         jr c,ap_3
         ld a,e
         ld (v_miny),a
ap_3
         ld a,(v_maxy)
         cp e
         ret nc
         ld a,e
         ld (v_maxy),a
         ret

; ---- prepare l objet en cours en mode vectoriel ----
prep_dyn
         ld a,(cur_last)
         call dir_index
         ld (v_dir),a
         ld a,(frame_cnt)
         bit 2,a
         jr nz,pz_1
         cpl
pz_1
         and 3
         ld (v_frame),a
         ld a,(v_frz)          ; animation figee  image 0
         or a
         jr z,pz_0
         xor a
         ld (v_frame),a
pz_0
         ld a,(cur_xh)         ; centre en pixels
         ld c,a
         ld b,0
         ld hl,xtab0
         ld a,(cur_x)
         rla
         jr nc,pz_2
         ld hl,xtab1
pz_2
         add hl,bc
         ld a,(hl)
         ld (v_cx),a
         ld a,(cur_yh)
         ld c,a
         ld b,0
         ld hl,ytab0
         ld a,(cur_y)
         rla
         jr nc,pz_3
         ld hl,ytab1
pz_3
         add hl,bc
         ld a,(hl)
         ld (v_cy),a
         ld hl,(v_cache)       ; meme position meme taille meme image  points deja prets
         ld de,v_cx
         ld b,6
pz_c1
         ld a,(de)
         cp (hl)
         jr nz,pz_c2
         inc de
         inc hl
         djnz pz_c1
         ld de,v_minx          ; reprise du rectangle
         ld bc,4
         ldir
         jr pz_c3
pz_c2
         ld hl,(v_cache)       ; cache vide  trace obligatoire
         ld a,(hl)
         cp 255
         jr z,pz_c4
         ld a,(rast_done)      ; deja un trace cette image  on garde l ancien
         or a
         jr z,pz_c4
         ld hl,(v_cache)
         ld de,6
         add hl,de
         ld de,v_minx
         ld bc,4
         ldir
         jr pz_c3
pz_c4
         ld a,(disp_cnt)       ; un affichage sur deux en 50 images par seconde
         and RMASK
         jr z,pz_c5
         ld hl,(v_cache)
         ld a,(hl)
         inc a
         jr z,pz_c5
         ld de,6
         add hl,de
         ld de,v_minx
         ld bc,4
         ldir
         jp pz_c3
pz_c5
         ld a,1
         ld (rast_done),a
         ld de,(v_cache)       ; nouvelle cle puis trace
         ld hl,v_cx
         ld bc,6
         ldir
         call rast
         ld hl,v_minx
         ld de,(v_cache)
         ex de,hl
         ld bc,6
         add hl,bc
         ex de,hl
         ld bc,4
         ldir
pz_c3
         ld a,(v_minx)         ; rectangle a restaurer
         srl a
         srl a
         ld (cur_nbx),a
         ld b,a
         ld a,(v_maxx)
         srl a
         srl a
         sub b
         inc a
         ld (cur_nw),a
         ld a,(v_miny)
         ld (cur_ny),a
         ld b,a
         ld a,(v_maxy)
         sub b
         inc a
         ld (cur_nh),a
         ld a,2
         ld (cur_non),a
         ld hl,(v_buf)
         ld (cur_nptr),hl
         ret

; ---- dessin des points dans le tampon ----
pts_buf                        ; HL = liste  nombre puis couples X Y
         ld a,(hl)
         or a
         ret z
         ld b,a
         inc hl
         ld a,(rg_y1)
         ld (pb_y+1),a
         ld a,(rg_x1)
         ld (pb_x+1),a
         ld d,PIX3/256
pb_l
         ld e,(hl)             ; X
         inc hl
         ld a,(hl)             ; Y
         inc hl
         push hl
pb_y     sub 0
         rrca
         rrca
         rrca
         ld l,a
         and &1F
         add a,BUF/256
         ld h,a
         ld a,l
         and &E0
         ld l,a
         ld a,e
         rrca
         rrca
         and &3F
pb_x     sub 0
         or l
         ld l,a
         ld a,e
         and 3
         add a,PIX3 AND 255
         ld e,a
         ld a,(de)
         or (hl)
         ld (hl),a
         pop hl
         djnz pb_l
         ret

vl_vac                         ; ROM 0989  aspirateur  11 Y puis 4 x 11 X
         defb &00,&20,&C0,&20,&10,&20,&E0,&E0,&E0,&20,&10
         defb &18,&20,&00,&E0,&00,&E0,&E0,&00,&20,&20,&00
         defb &14,&20,&00,&E0,&00,&E4,&E4,&00,&1C,&1C,&00
         defb &10,&20,&00,&E0,&00,&E8,&E8,&00,&18,&18,&00
         defb &0C,&20,&00,&E0,&00,&EC,&EC,&00,&14,&14,&00
vl_pow                         ; ROM 09C0  forme puissance  10 Y puis 4 x 10 X
         defb &10,&08,&F8,&E0,&F8,&08,&20,&08,&D0,&08,&04
         defb &F4,&F4,&00,&0C,&0C,&00,&18,&00,&E8,&00,&F8
         defb &F8,&00,&08,&08,&00,&18,&00,&E8,&FC,&FC,&FC
         defb &00,&04,&04,&00,&18,&00,&E8,&F8,&00,&00,&00
         defb &00,&00,&00,&18,&00,&E8
vl_gho                         ; ROM 09F2  fantome  4 images de 9 couples Y X
         defb &00,&F4,&1C,&20,&F8,&14,&14,&EC,&D8,&C4,&D8
         defb &3C,&14,&14,&F8,&EC,&1C,&E0,&00,&F0,&14,&24
         defb &F8,&14,&14,&EC,&E0,&C4,&E4,&3C,&14,&14,&F8
         defb &EC,&14,&DC,&00,&EC,&0C,&28,&F8,&14,&14,&EC
         defb &E8,&C4,&E8,&3C,&14,&14,&F8,&EC,&0C,&D8,&00
         defb &E8,&04,&2C,&F8,&14,&14,&EC,&F0,&C4,&F0,&3C
         defb &14,&14,&F8,&EC,&04,&D4
fac_tab                        ; pixels CPC par unite x 256 selon l echelle 0 a 48
         defb 0,2,4,6,8,10,12,14,15,17,19,21
         defb 23,25,27,29,31,33,35,37,39,41,42,44
         defb 46,48,50,52,54,56,58,60,62,64,66,68
         defb 69,71,73,75,77,79,81,83,85,87,89,91
         defb 93
pix3_tab                       ; plan B pour le pixel 0 1 2 3
         defb &08,&04,&02,&01

; ============================================================
; Demarrage  tables calculees et sprites fabriques une seule fois
; ============================================================
make_rev                       ; miroir horizontal d un octet  ordre des 4 pixels inverse
         ld hl,REV
mr_1
         ld a,l
         ld c,0
         ld b,4                ; plan A  bits 7 a 4
mr_2
         rla
         rr c
         djnz mr_2
         ld b,4                ; plan B  bits 3 a 0
mr_3
         rla
         rr c
         djnz mr_3
         ld a,c                ; C contient les 8 bits inverses  on remet les plans en place
         rrca
         rrca
         rrca
         rrca
         ld (hl),a
         inc l
         jr nz,mr_1
         ret

make_postab                    ; tables position vers pixel  128 plus ou moins 1 virgule 5 x
         ld c,0                ; C = octet haut de la position
mp_1
         ld a,c                ; HL = 3 x valeur signee
         ld l,a
         rla
         sbc a,a
         ld h,a
         ld d,h
         ld e,l
         add hl,hl
         add hl,de
         ld (g_t),hl
         sra h                 ; X0 = 128 + 3v / 2
         rr l
         ld b,XTAB0/256
         call mp_put
         ld hl,(g_t)           ; X1 = 128 + (6v + 3) / 4
         add hl,hl
         inc hl
         inc hl
         inc hl
         sra h
         rr l
         sra h
         rr l
         ld b,XTAB1/256
         call mp_put
         ld hl,(g_t)           ; Y0 = 128 - 3v / 2
         call neg_hl
         sra h
         rr l
         ld b,YTAB0/256
         call mp_put
         ld hl,(g_t)           ; Y1 = 128 + (-6v - 3) / 4
         call neg_hl
         add hl,hl
         dec hl
         dec hl
         dec hl
         sra h
         rr l
         sra h
         rr l
         ld b,YTAB1/256
         call mp_put
         inc c
         jr nz,mp_1
         ret
mp_put                         ; HL = decalage  B = page de la table  C = index
         ld de,128
         add hl,de
         ld a,h                ; hors de 0 a 254  255
         or a
         jr nz,mq_out
         ld a,l
         cp 255
         jr nz,mq_st
mq_out
         ld a,255
mq_st
         ld h,b
         ld l,c
         ld (hl),a
         ret
neg_hl
         ld a,l
         cpl
         ld l,a
         ld a,h
         cpl
         ld h,a
         inc hl
         ret

; ---- fabrication des sprites  7 formes x 2 directions x 4 images x 4 decalages ----
gen_sprites
         ld hl,SPR_AREA
         ld (g_dst),hl
         ld hl,SPR_PTRS
         ld (g_tab),hl
         ld hl,gen_list
         ld (g_list),hl
         ld b,7
gs_set
         push bc
         ld hl,(g_list)
         ld a,(hl)
         ld (g_shape),a
         inc hl
         ld a,(hl)
         ld (gn_scale),a
         inc hl
         ld (g_list),hl
         xor a
         ld (g_sd),a
gs_dir
         xor a
         ld (g_fr),a
gs_fr
         call gen_one
         ld hl,g_fr
         inc (hl)
         ld a,(hl)
         cp 4
         jr nz,gs_fr
         ld hl,g_sd
         inc (hl)
         ld a,(hl)
         cp 2
         jr nz,gs_dir
         pop bc
         djnz gs_set
         ret

gen_one
         ld a,(g_shape)
         ld (v_shape),a
         ld a,(gn_scale)
         ld (v_scale),a
         ld a,(g_fr)
         ld (v_frame),a
         ld a,(g_sd)           ; 0 droite  1 bas
         add a,a
         ld (v_dir),a
         ld a,128
         ld (v_cx),a
         ld (v_cy),a
         ld hl,PTS
         ld (v_buf),hl
         call rast
         ld hl,(g_tab)         ; pointeur du bloc dans la table
         ld de,(g_dst)
         ld (hl),e
         inc hl
         ld (hl),d
         inc hl
         ld (g_tab),hl
         ld a,(v_maxx)         ; W et H
         ld hl,v_minx
         sub (hl)
         inc a
         ld (g_w),a
         ld a,(v_maxy)
         ld hl,v_miny
         sub (hl)
         inc a
         ld (g_h),a
         ld hl,(g_dst)         ; en tete  OX OY H W puis 4 x  largeur et adresse
         ld a,(v_minx)
         sub 128
         ld (hl),a
         inc hl
         ld a,(v_miny)
         sub 128
         ld (hl),a
         inc hl
         ld a,(g_h)
         ld (hl),a
         inc hl
         ld a,(g_w)
         ld (hl),a
         inc hl
         ld (g_ent),hl
         ld de,12
         add hl,de
         ld (g_base),hl        ; debut des dessins
         xor a
         ld (g_k),a
go_k
         ld a,(g_w)            ; largeur minimale = (W + K + 3) / 4
         ld hl,g_k
         add a,(hl)
         add a,3
         srl a
         srl a
         ld (g_wb),a
         ld hl,(g_ent)         ; entree  largeur puis adresse
         ld (hl),a
         inc hl
         ld de,(g_base)
         ld (hl),e
         inc hl
         ld (hl),d
         inc hl
         ld (g_ent),hl
         ld a,(g_h)            ; taille = H x largeur
         ld b,a
         ld a,(g_wb)
         ld c,a
         xor a
go_m
         add a,c
         djnz go_m
         ld (g_size),a
         ld hl,(g_base)        ; effacement
         ld b,a
go_c
         ld (hl),0
         inc hl
         djnz go_c
         push hl
         ld hl,PTS
         ld a,(hl)
         inc hl
         ld b,a
go_p
         push bc
         ld a,(hl)             ; X relatif + decalage
         inc hl
         push hl
         ld hl,v_minx
         sub (hl)
         ld hl,g_k
         add a,(hl)
         ld d,a
         pop hl
         ld a,(hl)             ; Y relatif
         inc hl
         push hl
         ld hl,v_miny
         sub (hl)
         ld e,a
         ld hl,(g_base)        ; adresse = base + Y x largeur + X / 4
         ld a,(g_wb)
         ld c,a
         ld b,0
         ld a,e
         or a
         jr z,go_y2
go_y1
         add hl,bc
         dec a
         jr nz,go_y1
go_y2
         ld a,d
         srl a
         srl a
         ld c,a
         add hl,bc
         ld a,d
         and 3
         ld c,a
         push hl
         ld hl,pen2_tab
         add hl,bc
         ld a,(hl)
         pop hl
         or (hl)
         ld (hl),a
         pop hl
         pop bc
         djnz go_p
         pop hl
         ld (g_base),hl
         ld a,(g_k)
         inc a
         ld (g_k),a
         cp 4
         jp nz,go_k
         ld (g_dst),hl
         ret

; ============================================================
; Son  moteur de musique du BIOS Vectrex  routines F533 F687 F289
; et bruitages de la cartouche  routine 0104
; une passe par image de logique  registres envoyes une fois par affichage
; ============================================================
snd_init
         ld hl,sh_last
         ld b,14
ssni_1
         ld (hl),255
         inc hl
         djnz ssni_1
         xor a
         ld (m_flag),a
         ld (fx_req),a
         ld (fx_cur),a
         ld (mus_req),a
         ld (hum_ph),a
mus_clear                      ; routine F533  registres a zero  tout coupe
         ld hl,sh
         ld b,14
smc_1
         ld (hl),0
         inc hl
         djnz smc_1
         ld a,&3F
         ld (sh+7),a
         ret

snd_out                        ; envoie a l AY les registres qui ont change  routine F289
         ld hl,sh
         ld de,sh_last
         ld a,0
sso_1
         push af
         ld c,(hl)
         ld a,(de)
         cp c
         jr z,sso_2
         ld a,c
         ld (de),a
         pop af
         push af
         ld b,&F4              ; numero du registre sur le port A du PPI
         out (c),a
         ld bc,&F6C0           ; selection du registre
         out (c),c
         ld bc,&F600
         out (c),c
         ld a,(hl)
         ld b,&F4              ; valeur
         out (c),a
         ld bc,&F680           ; ecriture
         out (c),c
         ld bc,&F600
         out (c),c
sso_2
         inc hl
         inc de
         pop af
         inc a
         cp 14
         jr nz,sso_1
         ret

snd_tick                       ; routine 0104
         ld a,(mus_req)        ; nouvelle musique
         or a
         jr z,stk_1
         ld e,a
         xor a
         ld (mus_req),a
         ld a,e
         add a,a
         ld e,a
         ld d,0
         ld hl,mus_tab-2
         add hl,de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         jp mus_init
stk_1
         ld a,(m_flag)         ; musique en cours  pas de bruitage
         or a
         jp nz,mus_frame
         ld a,(fx_req)
         or a
         jr z,stk_2
         cp 9
         jr nc,stk_2
         ld (fx_cur),a
         add a,a
         ld e,a
         ld d,0
         ld hl,fx_init-2       ; frequence de depart  table 0184
         add hl,de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         ld (fx_x),hl
         xor a
         ld (fx_req),a
         ld (fx_t),a
stk_2
         ld a,(fx_cur)
         or a
         jr z,stk_hum
         ld e,a                ; melangeur  table 018F
         ld d,0
         ld hl,fx_mix-1
         add hl,de
         ld a,(hl)
         ld (sh+7),a
         ld a,e
         call fx_step          ; A = duree
         ld hl,fx_t
         cp (hl)
         jr z,stk_end
         jr c,stk_end
         inc (hl)
         ld a,13               ; volumes A et B
         ld (sh+8),a
         ld (sh+9),a
         jr stk_per
stk_end
         ld a,&3F              ; bruitage fini
         ld (sh+7),a
         xor a
         ld (fx_cur),a
         ld (fx_req),a
         jr stk_per
stk_hum
         ld a,(state)          ; moteur de l aspirateur  ROM C876
         ld c,14
         cp S_NORMAL
         jr z,stk_h1
         ld c,21
         cp S_POWER
         jr z,stk_h1
         ld a,&3F
         ld (sh+7),a
         ret
stk_h1
         ld a,11               ; routine 01A4
         ld (sh+8),a
         xor a
         ld (sh+9),a
         ld a,&3E
         ld (sh+7),a
         ld a,(hum_ph)         ; triangle 0 a 127 au pas C
         bit 7,a
         jr nz,stk_h2
         add a,c
         jp p,stk_h4
         ld a,&FF
         jr stk_h4
stk_h2
         and &7F
         sub c
         jp m,stk_h3
         or &80
         jr stk_h4
stk_h3
         xor a
stk_h4
         ld (hum_ph),a
         and &7F
         add a,a
         ld e,a
         ld d,0
         ld a,&38
         sub c
         ld l,a
         ld h,1                ; 256 + 56 - C - 2 x triangle
         or a
         sbc hl,de
         ld (fx_x),hl
stk_per                        ; periode de la voie B = 2 x X  convertie  x 4 sur 3
         ld hl,(fx_x)
         ld d,h
         ld e,l
         srl d
         rr e
         srl d
         rr e
         add hl,de
         srl d
         rr e
         srl d
         rr e
         add hl,de
         srl d
         rr e
         srl d
         rr e
         add hl,de
         srl d
         rr e
         srl d
         rr e
         add hl,de
         ld a,l
         ld (sh+2),a
         ld a,h
         ld (sh+3),a
         srl h                 ; voie A = X  moitie de la periode de la voie B
         rr l
         ld a,l
         ld (sh),a
         ld a,h
         ld (sh+1),a
         ret

fx_step                        ; A = bruitage  routines 01DE a 0215  HL = X
         ld hl,(fx_x)
         ld b,a
         ld a,(fx_t)
         ld c,a
         ld a,b
         cp 7                  ; menu  tic  deux notes qui montent
         jr nz,sfs_8
         ld de,-30
         ld a,2
         jp sfs_e
sfs_8
         cp 8                  ; menu  toc  deux notes qui descendent
         jr nz,sfs_1
         ld de,40
         ld a,2
         jp sfs_e
sfs_1
         cp 1
         jr nz,sfs_2
         ld de,-28
         ld a,4
         jr sfs_e
sfs_2
         cp 2
         jr nz,sfs_3
         ld de,6
         bit 1,c
         jr nz,sfs_21
         ld de,-16
sfs_21
         ld a,26
         jr sfs_e
sfs_3
         cp 3
         jr nz,sfs_4
         ld a,c
         cp 11
         jr nc,sfs_32
         cp 10
         jr nz,sfs_31
         ld hl,&80
sfs_31
         ld de,-10
         jr sfs_33
sfs_32
         ld de,12
         bit 1,c
         jr nz,sfs_33
         ld de,-7
sfs_33
         ld a,50
         jr sfs_e
sfs_4
         cp 4
         jr nz,sfs_5
         ld de,-15
         ld a,32
         jr sfs_e
sfs_5
         cp 5
         jr nz,sfs_6
         ld de,15
         ld a,32
         jr sfs_e
sfs_6
         ld de,10
         bit 2,c
         jr nz,sfs_61
         ld de,-13
sfs_61
         ld a,69
sfs_e
         add hl,de
         ld (fx_x),hl
         ret

mus_init                       ; HL = musique  routine F687
         ld e,(hl)
         inc hl
         ld d,(hl)
         inc hl
         ld (m_adsr),de
         ld e,(hl)
         inc hl
         ld d,(hl)
         inc hl
         ld (m_tw),de
         ld (m_ptr),hl
         call mus_clear
         ld a,&1F
         ld (m_env+1),a
         ld (m_env+2),a
         ld hl,0
         ld (m_base+2),hl
         ld (m_base+4),hl
         xor a
         ld (m_ch),a
         ld a,&80
         ld (m_flag),a
         jr mus_note

mus_frame                      ; routine F6B3
         ld hl,m_env           ; enveloppes
         ld b,3
smf_1
         ld a,(hl)
         cp &1F
         jr z,smf_2
         inc (hl)
smf_2
         inc hl
         djnz smf_1
         ld hl,m_twc           ; vibrato
         ld c,7
smf_3
         inc (hl)
         ld a,c
         cp (hl)
         jr nc,smf_4
         ld (hl),0
smf_4
         ld a,(hl)
         and 7
         inc hl
         push hl
         ld hl,(m_tw)
         add a,l
         ld l,a
         jr nc,smf_5
         inc h
smf_5
         ld a,(hl)
         pop hl
         ld (hl),a
         inc hl
         inc c
         ld a,c
         cp 10
         jr nz,smf_3
         ld hl,m_dur
         dec (hl)
         jr nz,mus_upd
mus_row                        ; routine F6E3  voie suivante
         ld a,(m_ch)
         dec a
         jp p,smr_1
         ld a,2
smr_1
         ld (m_ch),a
mus_note                       ; routine F6EC
         ld hl,(m_ptr)
         ld b,(hl)
         ld a,(m_ch)
         ld e,a
         ld d,0
         ld hl,m_env
         add hl,de
         ld (hl),0
         bit 6,b
         jr z,smn_t
         ld hl,mix_noise
         call smn_mix
         ld a,b
         and &1F
         ld (sh+6),a
         jr smn_next
smn_t
         ld hl,mix_tone
         call smn_mix
         ld a,b                ; periode de base de la voie
         and &3F
         add a,a
         ld l,a
         ld h,0
         push de
         ld de,freq_tab
         add hl,de
         pop de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         ex de,hl
         add hl,hl
         push de
         ld de,m_base
         add hl,de
         pop de
         ld (hl),e
         inc hl
         ld (hl),d
smn_next
         ld hl,(m_ptr)
         ld a,(hl)
         inc hl
         ld (m_ptr),hl
         or a
         jp m,mus_row          ; autre note dans le meme accord
         ld a,(hl)
         inc hl
         or a
         jp p,smn_d
         call mus_clear        ; fin de la musique
         xor a
         ld (m_flag),a
         ret
smn_d
         ld (m_ptr),hl
         and &3F
         ld (m_dur),a

mus_upd                        ; routine F74E  volumes et periodes
         ld hl,m_env
         ld de,sh+8
         ld b,3
smu_1
         push hl
         push de
         ld a,(hl)
         ld c,a
         srl a
         ld hl,(m_adsr)
         add a,l
         ld l,a
         jr nc,smu_2
         inc h
smu_2
         ld a,(hl)
         bit 0,c
         jr nz,smu_3
         rrca
         rrca
         rrca
         rrca
smu_3
         and &0F
         pop de
         ld (de),a
         inc de
         pop hl
         inc hl
         djnz smu_1
         ld hl,m_base
         ld de,sh
         ld bc,m_twc+1
smu_4
         push bc
         ld a,(bc)             ; vibrato signe
         ld c,a
         rla
         sbc a,a
         ld b,a
         ld a,(hl)
         inc hl
         push hl
         ld h,(hl)
         ld l,a
         add hl,bc
         ld a,l
         ld (de),a
         inc de
         ld a,h
         ld (de),a
         inc de
         pop hl
         inc hl
         pop bc
         inc bc
         inc bc
         ld a,e
         cp SH6 AND 255
         jr nz,smu_4
         ret

smn_mix                         ; HL = table  E = voie  melangeur  ET puis OU
         push de
         add hl,de
         ld a,(sh+7)
         and (hl)
         inc hl
         inc hl
         inc hl
         or (hl)
         ld (sh+7),a
         pop de
         ret

adsr_feb2                      ; enveloppe BIOS FEB2
         defb &FF,&EE,&DD,&CC,&00,&00,&00,&00,&00,&00,&00,&00,&00,&00,&00,&00
mus_1                          ; BIOS FE76
         defw adsr_feb2,tw_feb6
         defb &18,&06,&1A,&06,&1C,&0C,&18,&0C,&1A,&24,&23,&18
         defb &17,&06,&18,&06,&1A,&0C,&17,&0C,&18,&24,&24,&18
         defb &A4,&28,&0C,&A3,&26,&0C,&A1,&24,&0C,&9F,&23,&0C
         defb &9D,&21,&18,&9A,&1F,&18,&17,&06,&18,&06,&1A,&0C
         defb &17,&0C,&18,&24,&24,&24,&18,&80
adsr_fee8                      ; enveloppe BIOS FEE8
         defb &EE,&FF,&FF,&EE,&EE,&DD,&CC,&BB,&AA,&99,&88,&88,&88,&88,&88,&88
mus_6                          ; BIOS FD0D
         defw adsr_fee8,tw_feb6
         defb &93,&1F,&0C,&93,&1F,&06,&98,&9F,&24,&3C,&11,&80
mix_noise                      ; ROM F9E4
         defb &F7,&EF,&DF,&01,&02,&04
mix_tone                       ; ROM F9EA
         defb &FE,&FD,&FB,&08,&10,&20
mus_tab                        ; musiques 1 a 5  table 017C  puis 6 = allumage du BIOS
         defw mus_1,mus_2,mus_3,mus_4,mus_5,mus_6
fx_init                        ; ROM 0184  frequence de depart des 6 bruitages
         defw &00E5,&0100,&0180,&0300,&0140,&0110
         defw &0078,&005F      ; 7 et 8  sons du menu
fx_mix                         ; ROM 018F  melangeur des 6 bruitages
         defb &3C,&3C,&3C,&3C,&3C,&3E
         defb &3E,&3E          ; 7 et 8  voie A seule
freq_tab                       ; ROM FC8D  periodes des notes converties pour 1 MHz
         defw 638,602,568,536,506,478,451,425
         defw 402,379,358,338,319,301,284,268
         defw 253,239,225,213,201,189,179,169
         defw 159,151,142,134,127,119,113,107
         defw 101,95,89,85,80,75,71,67
         defw 63,60,57,53,50,47,45,42
         defw 40,37,35,33,31,30,28,27
         defw 25,24,23,21,20,19,18,0
adsr_ff16                      ; enveloppe BIOS FF16
         defb &FF,&FF,&EE,&EE,&DD,&DD,&CC,&CC,&00,&00,&00,&00,&00,&00,&00,&00
tw_feb6                        ; vibrato BIOS FEB6
         defb &00,&00,&00,&00,&00,&00,&00,&00
adsr_fe28                      ; enveloppe BIOS FE28
         defb &FF,&FE,&DC,&BA,&98,&76,&54,&32,&10,&00,&00,&00,&00,&00,&00,&00
adsr_fd69                      ; enveloppe BIOS FD69
         defb &EF,&FF,&FE,&DC,&BA,&00,&00,&00,&00,&00,&00,&00,&00,&00,&00,&00
mus_2                          ; BIOS FEF8
         defw adsr_ff16,tw_feb6
         defb &1C,&06,&1F,&06,&1C,&06,&18,&06,&1A,&06,&18,&06
         defb &15,&06,&13,&06,&18,&06,&13,&06,&17,&06,&18,&1E
         defb &18,&80
mus_3                          ; BIOS FF26
         defw adsr_fe28,tw_feb6
         defb &16,&0F,&16,&05,&16,&05,&16,&05,&1A,&0F,&16,&0F
         defb &1D,&0F,&1D,&05,&1D,&05,&1D,&05,&21,&0F,&1D,&32
         defb &1D,&80
mus_4                          ; BIOS FF62
         defw adsr_fe28,tw_feb6
         defb &1B,&0F,&16,&05,&16,&05,&16,&05,&17,&30,&16,&05
         defb &16,&05,&16,&05,&17,&30,&16,&80
mus_5                          ; BIOS FF7A
         defw adsr_fd69,tw_feb6
         defb &A0,&23,&12,&A0,&23,&0C,&9C,&20,&06,&9E,&21,&12
         defb &9C,&20,&32,&13,&80

; ============================================================
; Deux joueurs  contexte du joueur en cours
; ============================================================
ctx_tab                        ; adresse et longueur des variables propres a chaque joueur
         defw in_ac
         defb 2
         defw f_c7
         defb 2
         defw p_blink
         defb 3
         defw p_vis
         defb 2
         defw lives
         defb 1
         defw score_dirty
         defb 7
         defw shown
         defb 6
         defw bonus
         defb 1
         defw p_scale
         defb 1
         defw pl_obj
         defb 2
         defw 0

ctx_set                        ; A = joueur  ses variables sont mises en place
         ld hl,cur_pl
         cp (hl)
         ret z
         ld (hl),a
ctx_swap                       ; echange deroule  2 octets a la fois
         ld hl,(in_ac)
         ld de,(CTXB+0)
         ld (in_ac),de
         ld (CTXB+0),hl
         ld hl,(f_c7)
         ld de,(CTXB+2)
         ld (f_c7),de
         ld (CTXB+2),hl
         ld hl,(p_blink)
         ld de,(CTXB+4)
         ld (p_blink),de
         ld (CTXB+4),hl
         ld a,(p_blink+2)
         ld c,a
         ld a,(CTXB+6)
         ld (p_blink+2),a
         ld a,c
         ld (CTXB+6),a
         ld hl,(p_vis)
         ld de,(CTXB+7)
         ld (p_vis),de
         ld (CTXB+7),hl
         ld a,(lives)
         ld c,a
         ld a,(CTXB+9)
         ld (lives),a
         ld a,c
         ld (CTXB+9),a
         ld hl,(score_dirty)
         ld de,(CTXB+10)
         ld (score_dirty),de
         ld (CTXB+10),hl
         ld hl,(score_dirty+2)
         ld de,(CTXB+12)
         ld (score_dirty+2),de
         ld (CTXB+12),hl
         ld hl,(score_dirty+4)
         ld de,(CTXB+14)
         ld (score_dirty+4),de
         ld (CTXB+14),hl
         ld a,(score_dirty+6)
         ld c,a
         ld a,(CTXB+16)
         ld (score_dirty+6),a
         ld a,c
         ld (CTXB+16),a
         ld hl,(shown)
         ld de,(CTXB+17)
         ld (shown),de
         ld (CTXB+17),hl
         ld hl,(shown+2)
         ld de,(CTXB+19)
         ld (shown+2),de
         ld (CTXB+19),hl
         ld hl,(shown+4)
         ld de,(CTXB+21)
         ld (shown+4),de
         ld (CTXB+21),hl
         ld a,(bonus)
         ld c,a
         ld a,(CTXB+23)
         ld (bonus),a
         ld a,c
         ld (CTXB+23),a
         ld a,(p_scale)
         ld c,a
         ld a,(CTXB+24)
         ld (p_scale),a
         ld a,c
         ld (CTXB+24),a
         ld hl,(pl_obj)
         ld de,(CTXB+25)
         ld (pl_obj),de
         ld (CTXB+25),hl
         ret

pl_reset                       ; joueur en place remis a zero
         ld hl,ctx_tab
pr_1
         ld e,(hl)
         inc hl
         ld d,(hl)
         inc hl
         ld a,d
         or e
         jr z,pr_3
         ld b,(hl)
         inc hl
         xor a
pr_2
         ld (de),a
         inc de
         djnz pr_2
         jr pr_1
pr_3
         ld a,4                ; 4 aspirateurs de reserve
         ld (lives),a
         ld hl,obj0
         ld a,(cur_pl)
         or a
         jr z,pr_4
         ld hl,obj5
pr_4
         ld (pl_obj),hl
shown_rst                      ; score a redessiner en entier
         ld hl,shown
         ld b,6
srs_1
         ld (hl),255
         inc hl
         djnz srs_1
         ld a,1
         ld (score_dirty),a
         ret

ri_pl                          ; A = joueur  depart au centre
         push af
         call ctx_set
         pop af
         ld c,a
         inc a
         ld b,a
         ld a,(alive)
         and b
         jr nz,rp_1
         xor a                 ; hors jeu
         ld (p_vis),a
         ret
rp_1
         ld a,(rstbag)
         and b
         jr z,rp_2
         ld a,b
         cpl
         ld hl,rstbag
         and (hl)
         ld (hl),a
         xor a
         ld (m_cnt),a
         ld a,6
         ld (m_scale),a
rp_2
         push bc
         ld hl,(pl_obj)
         call load_obj
         pop bc
         xor a
         ld (in_ad),a
         ld (p_form),a
         ld (p_blink),a
         ld (cur_isg),a
         ld a,1
         ld (p_vis),a
         ld a,(nplay)          ; seul au centre  a deux  gauche et droite
         cp 2
         ld a,7
         jr nz,rp_3
         ld a,C2L
         dec b
         jr z,rp_4
         ld a,C2R
rp_4
         inc b
rp_3
         ld (cur_col),a
         ld a,9
         ld (cur_pos),a
         ld a,b                ; joueur 1 vers la droite  joueur 2 vers la gauche
         ld (cur_dir),a
         ld (cur_last),a
         ld e,c
         ld d,0
         ld hl,prot
         add hl,de
         ld (hl),100
         call set_from_cell
         call set_vel
         jp save_obj

inputs                         ; commandes des joueurs  une image de logique
         call read_dev
         xor a
         call ctx_set
         ld a,(nplay)
         cp 2
         ld a,15               ; seul  les 4 commandes
         jr nz,inp_1
         call ctl_bit
inp_1
         call dev_dirs
         call ri_8
         call input_post
         ld a,(nplay)
         cp 2
         ret nz
         ld a,1
         call ctx_set
         call ctl_bit2         ; joueur 2  sa commande
         call dev_dirs
         call ri_8
         jp input_post

ctl_bit                        ; A = bit de la commande du joueur 1
         ld a,(ctrl)
qcb_0
         push bc
         ld b,a
         ld a,1
         inc b
qcb_1
         dec b
         jr z,qcb_2
         add a,a
         jr qcb_1
qcb_2
         pop bc
         ret
ctl_bit2                       ; A = bit de la commande du joueur 2
         ld a,(ctrl2)
         jr qcb_0

dev_dirs                       ; A = commandes  0 ZQSD  1 fleches  2 joy 1  3 joy 2  L = directions
         ld l,0
         ld c,a
         rr c
         jr nc,dd_1
         ld a,(dv_k)
         or l
         ld l,a
dd_1
         rr c
         jr nc,dd_2
         ld a,(dv_a)
         or l
         ld l,a
dd_2
         rr c
         jr nc,dd_3
         ld a,(dv_j1)
         or l
         ld l,a
dd_3
         rr c
         ret nc
         ld a,(dv_j2)
         or l
         ld l,a
         ret

read_dev                       ; lecture protegee  l interruption ne touche pas au PPI
         ld a,1
         ld (ppi_busy),a
         call read_dev0
         xor a
         ld (ppi_busy),a
         ret
ppi_busy defb 0
read_dev0                      ; lignes 0 1 6 7 8 9  clavier et les 2 joysticks
         ld bc,&F40E
         out (c),c
         ld bc,&F6C0
         out (c),c
         ld bc,&F600
         out (c),c
         ld bc,&F792
         out (c),c
         ld hl,dv_row
         ld de,dv_lines
         ld b,6
rd_1
         push bc
         ld a,(de)
         inc de
         ld b,&F6
         out (c),a
         ld b,&F4
         in a,(c)
         cpl
         ld (hl),a
         inc hl
         pop bc
         djnz rd_1
         ld bc,&F782
         out (c),c
         ld bc,&F600
         out (c),c
         ld d,0
         ld a,(dv_row+5)       ; joystick 1
         and &0F
         ld e,a
         ld hl,rev4
         add hl,de
         ld a,(hl)
         ld (dv_j1),a
         ld a,(dv_row+2)       ; joystick 2
         and &0F
         ld e,a
         ld hl,rev4
         add hl,de
         ld a,(hl)
         ld (dv_j2),a
         ld c,0                ; fleches
         ld a,(dv_row)
         rra
         jr nc,qk_1
         set 3,c
qk_1
         rra
         jr nc,qk_2
         set 0,c
qk_2
         rra
         jr nc,qk_3
         set 2,c
qk_3
         ld a,(dv_row+1)
         rra
         jr nc,qk_4
         set 1,c
qk_4
         ld a,c
         ld (dv_a),a
         ld c,0                ; ZQSD en AZERTY  WASD en QWERTY
         ld a,(dv_row+3)
         bit 3,a
         jr z,qk_5
         set 3,c
qk_5
         bit 4,a
         jr z,qk_6
         set 2,c
qk_6
         bit 5,a
         jr z,qk_7
         set 0,c
qk_7
         ld a,(dv_row+4)
         bit 5,a
         jr z,qk_8
         set 1,c
qk_8
         ld a,c
         ld (dv_k),a
         ret

dv_lines
         defb &40,&41,&46,&47,&48,&49
rev4                           ; bits haut bas gauche droite vers 8 4 2 1
         defb 0,8,4,12,2,10,6,14,1,9,5,13,3,11,7,15

match_end                      ; manches jouees  le plus de points gagne
         xor a
         call ctx_set
         ld hl,score
         ld de,CTXB+11         ; score du joueur 2 dans la copie
         ld b,6
me_1
         ld a,(de)
         cp (hl)
         jr c,me_p1
         jr nz,me_p2
         inc hl
         inc de
         djnz me_1
         ld a,3                ; egalite
         ld hl,score
         jr me_w
me_p1
         ld a,1
         ld hl,score
         jr me_w
me_p2
         ld a,2
         ld hl,CTXB+11
me_w
         ld (winner),a         ; vainqueur et son score pour le menu
         ld de,wsc
         ld bc,6
         ldir
         ld a,(winner)
         add a,T_W1-1
me_3
         push af
         ld a,S_OVER
         ld (state),a
         ld hl,500
         ld (s_timer),hl
         ld a,&F0
         ld (txt_mask),a
         pop af
         call get_txt
         ld e,124
         jp print_c

scores_draw                    ; sans echange si rien n a change
         ld a,(score_dirty)
         or a
         call nz,draw_score
         ld a,(nplay)
         cp 2
         ret nz
         ld a,(CTXB+10)        ; score_dirty de l autre joueur dans la copie
         or a
         ret z
         ld a,(cur_pl)
         xor 1
         call ctx_set
         jp draw_score

hi_both
         xor a
         call ctx_set
         call hi_upd
         ld a,1
         call ctx_set
         ld a,(nplay)
         cp 2
         ret nz
         jp hi_upd

; ============================================================
; Plastron  vert partout  coffre jaune  cadre dans les marges
; ============================================================
lvx_set                        ; place de la manche en bas
         ld a,30
         ld (lv_x),a
         ld a,(plast)
         or a
         ret z
         ld a,2
         ld (lv_x),a
         ret

game_pal                       ; palette du jeu
         ld hl,palette
         ld a,(plast)
         or a
         jp z,set_pal
         ld hl,pal_plast
         jp set_pal

plast_draw                     ; apres le labyrinthe
         ld de,1*256+1         ; cadre exterieur
         ld b,254
         call hline
         ld de,1*256+254
         ld b,254
         call hline
         ld de,1*256+1
         ld b,254
         call vline
         ld de,254*256+1
         ld b,254
         call vline
         ld de,40*256+1        ; cartouches des joueurs en haut
         ld b,20
         call vline
         ld de,1*256+20
         ld b,40
         call hline
         ld de,215*256+1
         ld b,20
         call vline
         ld de,215*256+20
         ld b,40
         call hline
         ld a,&FF
         ld (txt_mask),a
         ld hl,t_one
         ld de,3*256+3
         call print_big
         ld hl,t_two
         ld de,56*256+3
         call print_big
         call plast_banner
         ld e,PY1              ; trame dans le rectangle  plan A
pld_1
         ld a,e
         sub PY1
         and 1
         jr nz,pld_3
         ld a,e
         call getline
         ld a,l
         add a,PX1
         ld l,a
         ld b,PX2-PX1+1
pld_2
         ld a,(hl)
         or &A0
         ld (hl),a
         inc l
         djnz pld_2
pld_3
         inc e
         ld a,e
         cp PY2+1
         jr nz,pld_1
         ld de,PMASK           ; masque du plan B  tout le plan A du rectangle devient jaune
         ld c,PY1
pld_4
         ld a,c
         call getline
         ld a,l
         add a,PX1
         ld l,a
         ld b,PX2-PX1+1
pld_5
         ld a,(hl)
         rrca
         rrca
         rrca
         rrca
         and &0F
         ld (de),a
         or (hl)
         ld (hl),a
         inc l
         inc de
         djnz pld_5
         inc c
         ld a,c
         cp PY2+1
         jr nz,pld_4
         ret

plast_banner
         ld a,&FF
         ld (txt_mask),a
         ld hl,t_banner
         ld e,245
         jp print_c

hline                          ; D = X  E = Y  B = longueur
         ld c,1
hln_1
         call plot
         inc d
         djnz hln_1
         ret

vline                          ; D = X  E = Y  B = longueur
         ld c,1
vln_1
         call plot
         inc e
         djnz vln_1
         ret

plast_fix                      ; zone en cours  plan B du rectangle remis
         ld a,(plast)
         or a
         ret z
         ld a,(state)
         cp S_MENU
         ret nc
         ld a,(rg_x1)          ; X1 = max  X2 = min
         cp PX1
         jr nc,pfx_1
         ld a,PX1
pfx_1
         ld b,a
         ld a,(rg_x2)
         cp PX2
         jr c,pfx_2
         ld a,PX2
pfx_2
         sub b
         ret c
         inc a
         ld (pf_w),a
         ld a,b
         sub PX1
         ld (pf_dx),a
         ld a,(rg_y1)          ; Y1 = max  Y2 = min
         cp PY1
         jr nc,pfx_3
         ld a,PY1
pfx_3
         ld c,a
         ld a,(rg_y2)
         cp PY2
         jr c,pfx_4
         ld a,PY2
pfx_4
         sub c
         ret c
         inc a
         ld (pf_h),a
         ld a,c                ; masque = PMASK + (Y1 - PY1) x 7 + dX
         sub PY1
         ld l,a
         ld h,0
         ld d,h
         ld e,l
         add hl,hl
         add hl,hl
         add hl,hl
         sbc hl,de
         ld a,(pf_dx)
         ld e,a
         add hl,de
         ld de,PMASK
         add hl,de
         ex de,hl              ; DE = masque
pfx_5
         push bc
         push de
         ld a,c
         call getline
         ld a,l
         add a,b
         ld l,a
         ld a,(pf_w)
         ld b,a
pfx_6
         ld a,(de)
         or (hl)
         ld (hl),a
         inc de
         inc l
         djnz pfx_6
         pop de
         ld hl,PX2-PX1+1
         add hl,de
         ex de,hl
         pop bc
         inc c
         ld hl,pf_h
         dec (hl)
         jr nz,pfx_5
         ret

pf_w     defb 0
pf_h     defb 0
pf_dx    defb 0
pal_plast
         defb &00,&54          ; noir
         defb &01,&52          ; vert vif  murs billets score
         defb &02,&52          ; vert vif  sprites
         defb &03,&4A          ; jaune vif  coffre et sprite sur le decor
         defb &10,&54

; ============================================================
; Clavier  menu  pause  textes
; ============================================================
intro_enter                    ; routine F000  son d allumage sur ecran noir
         call obj_off
         ld hl,pal_black
         call set_pal
         call cls
         ld hl,palette
         call set_pal
         ld a,S_INTRO
         ld (state),a
         xor a
         ld (i_phase),a
         ld (i_cnt),a
         ld (kedge),a
         ld a,&7F
         ld (kprev),a
         ld a,6
         ld (mus_req),a
         ret

st_intro
         ld a,(kedge)          ; feu  directement au menu
         and &10
         jp nz,menu_enter
         xor a
         ld (kedge),a
         ld hl,i_cnt
         ld a,(hl)
         cp 255
         jr z,si_1
         inc (hl)
si_1
         ld a,(mus_req)        ; musique en cours
         ld hl,m_flag
         or (hl)
         ret nz
         ld a,(i_phase)
         or a
         jr nz,si_2
         inc a                 ; ecran titre  routine F0A4
         ld (i_phase),a
         xor a
         ld (i_cnt),a
         ld a,1
         ld (mus_req),a
         ld a,&F0
         ld (txt_mask),a
         ld hl,t_title
         ld de,10*256+112
         call print_big
         ld hl,t_copy
         ld e,176
         jp print_c
si_2
         ld a,(i_cnt)          ; au moins 125 images  routine F0DF
         cp 125
         ret c
         jp menu_enter

t_copy   defb "@ GCE 1982",0

scan_keys                      ; lecture protegee  l interruption ne touche pas au PPI
         ld a,1
         ld (ppi_busy),a
         call scan_keys0
         xor a
         ld (ppi_busy),a
         ret
scan_keys0                     ; lit les lignes 0 a 9  calcule kbits et les fronts
         ld bc,&F40E
         out (c),c
         ld bc,&F6C0
         out (c),c
         ld bc,&F600
         out (c),c
         ld bc,&F792
         out (c),c
         ld hl,kbd
         ld e,&40
sk_1
         ld b,&F6
         ld a,e
         out (c),a
         ld b,&F4
         in a,(c)
         cpl
         ld (hl),a
         inc hl
         inc e
         ld a,e
         cp &4A
         jr nz,sk_1
         ld bc,&F782
         out (c),c
         ld bc,&F600
         out (c),c
         ld a,(kbd+9)          ; joystick  haut bas gauche droite
         and &0F
         ld c,a
         ld a,(kbd+9)          ; feu 1 et feu 2
         and &30
         jr z,sk_2
         set 4,c
sk_2
         ld a,(kbd)            ; fleches  haut droite bas  et ENTER du pave
         bit 0,a
         jr z,sk_3
         set 0,c
sk_3
         bit 1,a
         jr z,sk_4
         set 3,c
sk_4
         bit 2,a
         jr z,sk_5
         set 1,c
sk_5
         bit 6,a
         jr z,sk_6
         set 4,c
sk_6
         ld a,(kbd+1)          ; fleche gauche et COPY
         bit 0,a
         jr z,sk_7
         set 2,c
sk_7
         bit 1,a
         jr z,sk_8
         set 4,c
sk_8
         ld a,(kbd+2)          ; RETURN
         bit 2,a
         jr z,sk_9
         set 4,c
sk_9
         ld a,(kbd+5)          ; ESPACE
         bit 7,a
         jr z,sk_10
         set 4,c
sk_10
         ld a,(kbd+3)          ; P
         bit 3,a
         jr z,sk_11
         set 5,c
sk_11
         ld a,(kbd+8)          ; ESC
         bit 2,a
         jr z,sk_12
         set 6,c
sk_12
         ld a,(kbd+7)          ; C  generique
         bit 6,a
         jr z,sk_13
         set 7,c
sk_13
         ld a,c
         ld (kbits),a
         ld hl,kprev
         ld b,(hl)
         ld (hl),a
         ld a,b
         cpl
         and c
         ld hl,kedge
         or (hl)
         ld (hl),a
         ret

input_frame                    ; une fois par affichage  P met le jeu en pause
         call scan_keys
         ld a,(state)
         cp S_OVER
         ret nc
         ld a,(kedge)
         bit 5,a
         ret z
         xor a
         ld (kedge),a
         ld b,8                ; son coupe
ip_s
         ld a,b
         ld c,0
         call ay_w
         ld hl,sh_last
         ld e,b
         ld d,0
         add hl,de
         ld (hl),0
         inc b
         ld a,b
         cp 11
         jr nz,ip_s
         ld a,&F0
         ld (txt_mask),a
         ld a,T_PAUSE
         call get_txt
         ld e,246
         call print_c
ip_w
         ld a,(vbl_cnt)
         or a
         jr z,ip_w
         xor a
         ld (vbl_cnt),a
         call scan_keys
         ld a,(kedge)
         ld b,a
         xor a
         ld (kedge),a
         bit 6,b               ; ESC  abandon et retour au menu
         jr nz,ip_q
         bit 5,b
         jr z,ip_w
         ld hl,t_blank5
         ld e,246
         call print_c
         ld a,(plast)
         or a
         call nz,plast_banner
         ld a,(state)
         cp S_START
         call z,show_info
         xor a
         ld (vbl_cnt),a
         ret
ip_q
         call hi_both
         jp menu_enter

ay_w                           ; A = registre  C = valeur
         push bc
         ld b,&F4
         out (c),a
         ld a,c
         ld bc,&F6C0
         out (c),c
         ld bc,&F600
         out (c),c
         ld b,&F4
         out (c),a
         ld bc,&F680
         out (c),c
         ld bc,&F600
         out (c),c
         pop bc
         ret

set_pal                        ; HL = 5 paires stylo couleur
         ld d,5
         ld b,&7F
spl_1
         ld a,(hl)
         inc hl
         out (c),a
         ld a,(hl)
         inc hl
         out (c),a
         dec d
         jr nz,spl_1
         ret

cls
         ld hl,&C000
         ld de,&C001
         ld bc,&3FFF
         ld (hl),0
         ldir
         ret

obj_off                        ; plus aucun sprite a effacer ni a dessiner
         ld hl,obj0
         ld b,NOBJ
oo_1
         push hl
         ld de,OEON
         add hl,de
         ld (hl),0
         pop hl
         push hl
         ld de,ONON
         add hl,de
         ld (hl),0
         pop hl
         ld de,OBJ_SIZE
         add hl,de
         djnz oo_1
         ret

hi_upd                         ; meilleur score
         ld hl,score
         ld de,hisc
         ld b,6
hu_1
         ld a,(de)
         cp (hl)
         jr c,hu_2
         ret nz
         inc hl
         inc de
         djnz hu_1
         ret
hu_2
         ld hl,score
         ld de,hisc
         ld bc,6
         ldir
         ret

menu_enter
         call mus_clear        ; plus de son
         xor a
         ld (m_flag),a
         ld (fx_cur),a
         ld (fx_req),a
         ld (mus_req),a
         ld (m_sel),a
         ld (kedge),a
         call obj_off
         ld hl,pal_black
         call set_pal
         ld a,S_MENU
         ld (state),a
         call menu_draw
         ld hl,pal_menu
         call set_pal
         ld a,&7F              ; touches tenues ignorees jusqu au relachement
         ld (kprev),a
         xor a
         ld (vbl_cnt),a
         ret

menu_draw
         call cls
         call unrle_top        ; haut  trophee  titre  lauriers
         ld hl,fr_main         ; cadre principal
         call frame
         ld hl,fr_score        ; cadre du meilleur score
         call frame
         ld hl,fr_help         ; cadre de l aide
         call frame
         ld hl,stripes         ; traits roses de chaque cote du score
qmd_s
         ld a,(hl)
         or a
         jr z,qmd_s2
         ld d,a
         inc hl
         ld e,(hl)
         inc hl
         ld b,(hl)
         inc hl
         push hl
         ld c,2
qmd_s1
         call pset
         inc d
         djnz qmd_s1
         pop hl
         jr qmd_s
qmd_s2
menu_texts
         call menu_items
         ld de,15*256+169      ; meilleur score  stylo 3
         ld bc,34*256+19
         xor a
         call bfill
         ld a,&FF
         ld (txt_mask),a
         ld a,(winner)         ; apres un duel  le vainqueur
         or a
         jr z,qmt_h
         add a,T_V1-1
         call get_txt
         ld e,169
         call print_c
         ld hl,t_cup           ; une coupe de chaque cote
         ld de,16*256+169
         call print_str
         ld hl,t_cup
         ld de,46*256+169
         call print_str
         ld hl,wsc
         jr qmt_n
qmt_h
         ld a,T_HI
         call get_txt
         ld e,169
         call print_c
         ld hl,hisc
qmt_n
         call num_str
         ld hl,numbuf
         ld e,180
         call print_c
         ld de,1*256+212       ; aide  stylo 1
         ld bc,62*256+33
         xor a
         call bfill
         ld a,&F0
         ld (txt_mask),a
         ld a,T_H1
         call get_txt
         ld e,214
         call print_c
         ld a,T_H2
         call get_txt
         ld e,225
         call print_c
         ld a,T_H3
         call get_txt
         ld e,236
         jp print_c

menu_items                     ; barre bleue et texte jaune pour le choix  blanc pour les autres
         ld b,0
qmi_l
         push bc
         call mi_one
         pop bc
         inc b
         ld a,b
         cp 6
         jr nz,qmi_l
         xor a
         call set_txor
         jp rt_build
mi_one
         ld a,b                ; Y = 91 + 12 x choix
         call sel_y
         ld (qmi_y),a
         sub 2                 ; barre ou fond  12 lignes  octets 2 a 61
         ld e,a
         ld d,2
         ld a,(m_sel)
         cp b
         ld a,0
         jr nz,qmi_b
         ld a,&FF
qmi_b
         push bc
         ld bc,60*256+12
         call bfill
         pop bc
         ld a,(m_sel)
         cp b
         jr nz,qmi_n
         ld a,&FF              ; choix  stylo 2 sur la barre  stylo 3
         call set_txor
         ld a,&F0
         ld (txt_mask),a
         push bc
         ld hl,t_cur
         ld a,(qmi_y)
         ld e,a
         ld d,3
         call print_str
         pop bc
         jr qmi_t
qmi_n
         xor a
         call set_txor
         ld a,&0F
         ld (txt_mask),a
qmi_t
         ld a,(qmi_y)          ; texte du choix
         ld e,a
         ld d,6
         ld a,b
         or a
         ld a,T_PLAY
         jr z,mi_2
         ld a,b
         cp 5
         ld a,T_LANG
         jr z,mi_2
         ld a,b
         cp 4
         jr nz,mi_4
         ld a,(plast)
         add a,T_PLA0
         jr mi_2
mi_4
         ld a,b
         cp 1
         jr nz,mi_3
         ld a,(nplay)
         add a,T_PL1-1
         call get_txt
         call print_str
         ld a,(nplay)          ; a deux  nombre de manches
         cp 2
         ret nz
         ld d,30
         ld a,T_RND
         call get_txt
         call print_str
         ld a,(nround)
         add a,48
         jp put_char
mi_2
         call get_txt
         jp print_str
mi_3
         cp 2                  ; JOUEUR 1 ou JOUEUR 2 puis la commande
         ld a,T_J1
         jr z,mi_5
         ld a,T_J2
mi_5
         push bc
         call get_txt
         call print_str
         pop bc
         ld a,b
         cp 2
         ld a,(ctrl)
         jr z,mi_6
         ld a,(nplay)
         dec a
         ld a,T_ABS
         jr z,mi_2
         ld a,(ctrl2)
mi_6
         ld hl,dev_ids
         add a,l
         ld l,a
         jr nc,mi_7
         inc h
mi_7
         ld a,(hl)
         jr mi_2

dev_ids  defb T_D0,T_D1,T_D2,T_D3

sel_y                          ; A = choix  A = Y du texte  91 + 12 x choix
         add a,a
         add a,a
         ld c,a
         add a,a
         add a,c
         add a,91
         ret

qmi_y     defb 0

set_txor                       ; A = 0 texte normal  FF texte en creux sur la barre
         ld (pcx_1+1),a
         ld (pcx_2+1),a
         ret

rt_build                       ; bandes de couleurs  le choix en jaune
         di
         ld hl,rt_static
         ld de,rt_ram
         ld bc,8*4+1
         ldir
         ld a,(m_sel)          ; Y du choix
         call sel_y
         push af
         add a,36
         ld (rt_ram+12),a
         pop af
         add a,49
         ld (rt_ram+16),a
         ei
         ld a,1                ; couleurs par bandes en route
         ld (rt_on),a
         ret

rt_static                      ; ligne  stylo 1  stylo 2  stylo 3
         defb 4,&55,&4D,&4A    ; entete dans la bordure  bleu  magenta  jaune
         defb 61,&4A,&4C,&4E   ; titre ligne 22  jaune  rouge  orange
         defb 121,&53,&4B,&44  ; menu ligne 82  cyan  blanc  barre bleue
         defb 128,&53,&4A,&44  ; choix en jaune  ligne calculee
         defb 141,&53,&4B,&44  ; fin du choix  ligne calculee
         defb 201,&53,&4D,&4A  ; score ligne 162  cyan  rose  jaune
         defb 217,&53,&4D,&4B  ; chiffres ligne 178 en blanc
         defb 240,&53,&53,&53  ; aide ligne 201 en cyan
         defb 255

isr                            ; compte les VBL  et couleurs du menu par bandes
         push af
         push bc
         push de
         push hl
         ld b,&F5
         in a,(c)
         rra
         jr nc,qis_1
         ld hl,vbl_cnt         ; interruption de la VBL  2 lignes apres son debut
         inc (hl)
         ld a,(state)          ; menu  intro  generique  le son ici
         cp S_MENU
         jr c,qis_s
         ld a,(ppi_busy)       ; pas pendant une lecture du clavier
         or a
         jr nz,qis_s
         call snd_tick
         call snd_out
qis_s
         ld hl,rt_ram
         ld (rt_ptr),hl
         ld a,2
         jr qis_2
qis_1
         ld a,(rt_line)        ; 52 lignes plus loin
         add a,52
         jr c,qis_x
qis_2
         ld (rt_line),a
         ld d,a                ; D = ligne en cours  depuis le debut de la VBL
         ld a,(rt_on)
         or a
         jr z,qis_x
         ld a,d
         add a,52              ; C = ligne de la prochaine interruption
         jr nc,qis_3
         ld a,255
qis_3
         ld c,a
         ld hl,(rt_ptr)
qis_4
         ld a,(hl)
         cp c
         jr nc,qis_9
         ld e,a
         sub d                 ; lignes a attendre
         jr c,qis_6
         jr z,qis_6
         ld b,a
qis_5
         ld a,14               ; 64 microsecondes par ligne
qis_5a
         dec a
         jr nz,qis_5a
         nop
         nop
         nop
         djnz qis_5
qis_6
         ld b,&7F              ; stylos 1 2 3
         inc hl
         ld a,1
         out (c),a
         ld a,(hl)
         out (c),a
         inc hl
         ld a,2
         out (c),a
         ld a,(hl)
         out (c),a
         inc hl
         ld a,3
         out (c),a
         ld a,(hl)
         out (c),a
         inc hl
         ld d,e
         inc d
         jr qis_4
qis_9
         ld (rt_ptr),hl
qis_x
         pop hl
         pop de
         pop bc
         pop af
         ei
         ret

rt_on    defb 0                ; 1 pendant le menu
rt_line  defb 0
rt_ptr   defw rt_ram

unrle_top                      ; image du haut  n < 128  n+1 octets  n >= 128  repete n-125 fois
         xor a
         ld (ut_y),a
         call qut_nl
         ld hl,menu_top
qut_1
         ld a,(ut_y)
         cp 80
         ret z
         ld a,(hl)
         inc hl
         cp 128
         jr nc,qut_rep
         inc a
         ld b,a
qut_lit
         ld a,(hl)
         inc hl
         call qut_put
         djnz qut_lit
         jr qut_1
qut_rep
         sub 125
         ld b,a
         ld a,(hl)
         inc hl
qut_r1
         call qut_put
         djnz qut_r1
         jr qut_1
qut_put                         ; A = octet  DE = ecran  C = reste de la ligne
         ld (de),a
         inc e
         dec c
         ret nz
         push hl
         push af
         ld a,(ut_y)
         inc a
         ld (ut_y),a
         call qut_nl
         pop af
         pop hl
         ret
qut_nl                          ; DE = debut de la ligne ut_y  C = 64
         ld a,(ut_y)
         call getline
         ex de,hl
         ld c,64
         ret

bfill                          ; D = X octet  E = Y  B = largeur  C = hauteur  A = valeur
         ld (qbf_v+1),a
qbf_1
         push bc
         push de
         ld a,e
         call getline
         ld a,d
         add a,l
         ld l,a
qbf_v     ld a,0
qbf_2
         ld (hl),a
         inc l
         djnz qbf_2
         pop de
         pop bc
         inc e
         dec c
         jr nz,qbf_1
         ret

pset                           ; D = X  E = Y  C = stylo 0 a 3
         push bc
         push de
         push hl
         ld a,e
         call getline
         ld a,d
         srl a
         srl a
         add a,l
         ld l,a
         ld a,d
         and 3
         ld b,a
         ld e,c                ; stylo
         ld c,&88              ; masque des 2 plans
         ld d,0                ; bits a poser
         inc b
qps_1
         dec b
         jr z,qps_2
         srl c
         jr qps_1
qps_2
         ld a,c
         and &F0
         bit 0,e
         jr z,qps_3
         ld d,a
qps_3
         ld a,c
         and &0F
         bit 1,e
         jr z,qps_4
         or d
         ld d,a
qps_4
         ld a,c
         cpl
         and (hl)
         or d
         ld (hl),a
         pop hl
         pop de
         pop bc
         ret

frame                          ; HL = X1 Y1 X2 Y2 coupe stylo  trait de 2 pixels
         ld de,fr_x1
         ld bc,4
         ldir
         ld a,(hl)
         ld (fr_c),a
         inc hl
         ld a,(hl)
         ld (fr_p),a
         call oct
         ld hl,fr_x1           ; second trait a l interieur
         inc (hl)
         inc hl
         inc (hl)
         inc hl
         dec (hl)
         inc hl
         dec (hl)
oct                            ; octogone  cotes et coins coupes
         ld a,(fr_p)
         ld c,a
         ld a,(fr_c)           ; haut et bas  de X1+coupe a X2-coupe
         ld b,a
         ld a,(fr_x1)
         add a,b
         ld d,a
         ld a,(fr_x2)
         sub b
         sub d
         inc a
         ld b,a
         push bc
         push de
         ld a,(fr_y1)
         ld e,a
qoc_1
         call pset
         inc d
         djnz qoc_1
         pop de
         pop bc
         ld a,(fr_y2)
         ld e,a
qoc_2
         call pset
         inc d
         djnz qoc_2
         ld a,(fr_c)           ; gauche et droite  de Y1+coupe a Y2-coupe
         ld b,a
         ld a,(fr_y1)
         add a,b
         ld e,a
         ld a,(fr_y2)
         sub b
         sub e
         inc a
         ld b,a
         push bc
         push de
         ld a,(fr_x1)
         ld d,a
qoc_3
         call pset
         inc e
         djnz qoc_3
         pop de
         pop bc
         ld a,(fr_x2)
         ld d,a
qoc_4
         call pset
         inc e
         djnz qoc_4
         ld a,(fr_c)           ; 4 coins en diagonale
         or a
         ret z
         ld b,a
qoc_5
         push bc
         ld a,(fr_c)
         sub b                 ; k = 0 a coupe-1
         ld l,a
         ld a,(fr_x1)          ; haut gauche  X1+coupe-k  Y1+k
         ld h,a
         ld a,(fr_c)
         add a,h
         sub l
         ld d,a
         ld a,(fr_y1)
         add a,l
         ld e,a
         call pset
         ld a,(fr_x2)          ; haut droit  X2-coupe+k  Y1+k
         ld h,a
         ld a,(fr_c)
         ld b,a
         ld a,h
         sub b
         add a,l
         ld d,a
         call pset
         ld a,(fr_c)           ; bas droit  X2-k  Y2-coupe+k
         ld b,a
         ld a,(fr_y2)
         sub b
         add a,l
         ld e,a
         ld a,(fr_x2)
         sub l
         ld d,a
         call pset
         ld a,(fr_x1)          ; bas gauche  X1+k  Y2-coupe+k
         add a,l
         ld d,a
         call pset
         pop bc
         djnz qoc_5
         ret

fr_main  defb 0,84,255,198,6,1      ; X1 Y1 X2 Y2 coupe stylo
fr_score defb 56,164,199,193,5,2
fr_help  defb 0,204,255,253,6,1
stripes                         ; X Y longueur  traits roses
         defb 32,172,18,32,176,14,32,180,10
         defb 206,172,18,210,176,14,214,180,10
         defb 0

st_menu
         ld a,(kedge)
         ld b,a
         xor a
         ld (kedge),a
         bit 7,b               ; C  generique
         jp nz,cred_enter
         bit 0,b               ; haut
         jr z,sm_0
         ld a,(m_sel)
sm_u
         dec a
         jp p,sm_u1
         ld a,5
sm_u1
         call sm_skip
         jr z,sm_u
         jr sm_00
sm_0
         bit 1,b               ; bas
         jr z,sm_1
         ld a,(m_sel)
sm_d
         inc a
         cp 6
         jr c,sm_d1
         xor a
sm_d1
         call sm_skip
         jr z,sm_d
sm_00
         ld (m_sel),a
         ld a,7                ; tic
         ld (fx_req),a
         push bc
         call menu_items
         pop bc
sm_1
         ld a,(m_sel)
         or a
         jp z,sm_2
         ld c,a
         ld a,b                ; gauche droite ou feu
         and &1C
         ret z
         ld a,8                ; toc
         ld (fx_req),a
         ld a,c
         cp 1
         jr nz,sm_3
         ld a,(nplay)          ; a deux  gauche et droite changent les manches
         cp 2
         jr nz,sm_1b
         bit 4,b               ; feu  retour a 1 joueur
         jr nz,sm_1b
         ld a,(nround)
         bit 3,b
         jr z,sm_1c
         inc a                 ; droite  plus  9 puis 1
         cp 10
         jr c,sm_1d
         ld a,1
         jr sm_1d
sm_1c
         dec a                 ; gauche  moins  1 puis 9
         jr nz,sm_1d
         ld a,9
sm_1d
         ld (nround),a
         jp menu_items
sm_1b
         ld a,(nplay)          ; 1 ou 2 joueurs
         xor 3
         ld (nplay),a
         call ctl_fix
         jp menu_items
sm_3
         cp 2
         jr nz,sm_3b
         ld a,(ctrl)           ; commande du joueur 1
         inc a
         and 3
         ld (ctrl),a
         call ctl_fix
         jp menu_items
sm_3b
         cp 3
         jr nz,sm_4
         ld hl,ctrl            ; commande du joueur 2  pas celle du joueur 1
         ld a,(ctrl2)
sm_3c
         inc a
         and 3
         cp (hl)
         jr z,sm_3c
         ld (ctrl2),a
         jp menu_items
sm_4
         cp 4
         jr nz,sm_6
         ld a,(plast)          ; plastron oui ou non
         xor 1
         ld (plast),a
         jp menu_items
sm_6
         ld a,(lang)           ; 5 langues
         inc a
         cp 5
         jr c,sm_7
         xor a
sm_7
         ld (lang),a
         jp menu_texts

sm_skip                        ; A = choix  Z si ligne du joueur 2 a 1 joueur
         cp 3
         ret nz
         ld c,a
         ld a,(nplay)
         cp 1
         ld a,c
         ret

ctl_fix                        ; le joueur 2 change si le joueur 1 a pris sa commande
         ld hl,ctrl
         ld a,(ctrl2)
         cp (hl)
         ret nz
qcf_1
         inc a
         and 3
         cp (hl)
         jr z,qcf_1
         ld (ctrl2),a
         ret

sm_2
         bit 4,b               ; jouer
         ret z
         xor a                 ; fin des couleurs par bandes
         ld (rt_on),a
         ld (winner),a         ; le vainqueur s efface
         ld hl,pal_black
         call set_pal
         ld a,5                ; musique du depart de partie
         ld (mus_next),a
         call lvx_set
         call game_init
         jp game_pal

get_txt                        ; A = numero de texte  HL = texte dans la langue choisie  DE garde
         push de
         ld e,a                ; numero x 5 + langue
         add a,a
         add a,a
         add a,e
         ld hl,lang
         add a,(hl)
         ld l,a
         ld h,0
         add hl,hl
         ld de,txt_tab
         add hl,de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         pop de
         ret

num_str                        ; HL = 6 chiffres  numbuf = texte sans zeros de tete
         ld de,numbuf
         ld b,6
         ld c,0
ns_1
         ld a,(hl)
         or c
         jr nz,ns_2
         ld a,b
         cp 1
         jr z,ns_2
         ld a,32
         jr ns_3
ns_2
         ld c,1
         ld a,(hl)
         add a,48
ns_3
         ld (de),a
         inc hl
         inc de
         djnz ns_1
         xor a
         ld (de),a
         ret

print_c                        ; HL = texte  E = Y  centre
         push hl
         ld d,32
pcn_1
         ld a,(hl)
         or a
         jr z,pcn_2
         dec d
         inc hl
         jr pcn_1
pcn_2
         pop hl
print_str                      ; HL = texte  D = X en octets  E = Y
         ld a,(hl)
         or a
         ret z
         inc hl
         push hl
         push de
         call put_char
         pop de
         inc d
         inc d
         pop hl
         jr print_str

put_char                       ; A = caractere  D = X  E = Y  8 x 8 pixels
         call glyph
         ld b,8
pch_1
         push bc
         ld a,e
         call getline
         ld a,d
         add a,l
         ld l,a
         push de
         ld de,(pc_g)
         ld a,(de)
         inc de
         ld (pc_g),de
         ld c,a
         and &F0               ; 4 pixels de gauche  meme motif sur les deux plans
         ld b,a
         rrca
         rrca
         rrca
         rrca
         or b
         ld b,a
         ld a,(txt_mask)
         and b
pcx_1    xor 0
         ld (hl),a
         inc l
         ld a,c                ; 4 pixels de droite
         and &0F
         ld b,a
         rlca
         rlca
         rlca
         rlca
         or b
         ld b,a
         ld a,(txt_mask)
         and b
pcx_2    xor 0
         ld (hl),a
         pop de
         inc e
         pop bc
         djnz pch_1
         ret

glyph                          ; A = caractere  pc_g = dessin
         sub 32
         ld l,a
         ld h,0
         add hl,hl
         add hl,hl
         add hl,hl
         ld bc,font8
         add hl,bc
         ld (pc_g),hl
         ret

print_big                      ; HL = texte  D = X  E = Y  16 x 16 pixels
         ld a,(hl)
         or a
         ret z
         inc hl
         push hl
         push de
         call put_big
         pop de
         ld a,d
         add a,4
         ld d,a
         pop hl
         jr print_big

put_big
         call glyph
         ld b,8
pbg_1
         push bc
         ld hl,(pc_g)
         ld c,(hl)
         inc hl
         ld (pc_g),hl
         ld hl,big_buf
         ld b,4
pbg_2
         ld a,c                ; 2 pixels doubles  4 pixels
         rlca
         rlca
         ld c,a
         and 3
         push hl
         ld hl,dbl_tab
         add a,l
         ld l,a
         jr nc,pbg_3
         inc h
pbg_3
         ld a,(hl)
         pop hl
         ld (hl),a
         inc hl
         djnz pbg_2
         call pbg_ln
         inc e
         call pbg_ln
         inc e
         pop bc
         djnz pbg_1
         ret
pbg_ln
         ld a,e
         call getline
         ld a,d
         add a,l
         ld l,a
         push de
         ld de,big_buf
         ld a,(txt_mask)
         ld c,a
         ld b,4
pbg_4
         ld a,(de)
         and c
         ld (hl),a
         inc de
         inc l
         djnz pbg_4
         pop de
         ret

deco_spr                       ; A = numero de sprite  D = X en octets  E = Y  premiere version
         ld l,a
         ld h,0
         add hl,hl
         ld bc,SPR_PTRS
         add hl,bc
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         inc hl
         inc hl
         ld a,(hl)             ; hauteur
         ld (r_h),a
         inc hl
         inc hl
         ld a,(hl)             ; largeur de la version 0
         ld (r_w),a
         inc hl
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         ld a,d
         ld (r_bx),a
         ld a,e
         ld (r_y),a
         ex de,hl
         jp ob_scr

dbl_tab
         defb &00,&33,&CC,&FF
pal_black
         defb &00,&54,&01,&54,&02,&54,&03,&54,&10,&54
pal_menu
         defb &00,&54          ; noir
         defb &01,&4B          ; blanc
         defb &02,&53          ; cyan vif
         defb &03,&4A          ; jaune vif
         defb &10,&54

T_PLAY   equ 0
T_LANG   equ 1
T_HI     equ 2
T_H1     equ 3
T_H2     equ 4
T_H3     equ 5
T_END    equ 6
T_PL1    equ 7
T_PL2    equ 8
T_J1     equ 9
T_D0     equ 10
T_D1     equ 11
T_D2     equ 12
T_J2     equ 19
T_D3     equ 20
T_ABS    equ 21
T_RND    equ 22
T_V1     equ 23
T_V2     equ 24
T_VD     equ 25
T_W1     equ 13
T_W2     equ 14
T_WD     equ 15
T_PLA0   equ 16
T_PLA1   equ 17
T_PAUSE  equ 18
txt_tab                        ; 5 langues par texte  fr en es it de
         defw xplay_fr,xplay_en,xplay_es,xplay_it,xplay_de
         defw xlang_fr,xlang_en,xlang_es,xlang_it,xlang_de
         defw xhi_fr,xhi_en,xhi_es,xhi_it,xhi_de
         defw xh1_fr,xh1_en,xh1_es,xh1_it,xh1_de
         defw xh2_fr,xh2_en,xh2_es,xh2_it,xh2_de
         defw xh3_fr,xh3_en,xh3_es,xh3_it,xh3_de
         defw xend_fr,xend_en,xend_fr,xend_it,xend_de
         defw xpl1_fr,xpl1_en,xpl1_es,xpl1_it,xpl1_de
         defw xpl2_fr,xpl2_en,xpl2_es,xpl2_it,xpl2_de
         defw xj1_fr,xj1_en,xj1_es,xj1_it,xj1_de
         defw xd0_fr,xd0_en,xd0_es,xd0_it,xd0_de
         defw xd1_fr,xd1_en,xd1_es,xd1_it,xd1_de
         defw xd2,xd2,xd2,xd2,xd2
         defw xw1_fr,xw1_en,xw1_es,xw1_it,xw1_de
         defw xw2_fr,xw2_en,xw2_es,xw2_it,xw2_de
         defw xwd_fr,xwd_en,xwd_es,xwd_it,xwd_de
         defw xpla0_fr,xpla0_en,xpla0_es,xpla0_it,xpla0_de
         defw xpla1_fr,xpla1_en,xpla1_es,xpla1_it,xpla1_de
         defw xpause_fr,xpause_fr,xpause_es,xpause_es,xpause_fr
         defw xj2_fr,xj2_en,xj2_es,xj2_it,xj2_de
         defw xd3,xd3,xd3,xd3,xd3
         defw xabs_fr,xabs_en,xabs_es,xabs_it,xabs_de
         defw xrnd_fr,xrnd_fr,xrnd_es,xrnd_it,xrnd_de
         defw xv1_fr,xv1_en,xv1_es,xv1_it,xv1_de
         defw xv2_fr,xv2_en,xv2_es,xv2_it,xv2_de
         defw xvd_fr,xvd_en,xvd_es,xvd_it,xvd_de
t_title  defb "CLEAN SWEEP",0
t_blank5 defb "     ",0
t_cur    defb ">",0
t_nocur  defb " ",0
t_banner defb "* CLEAN SWEEP $",0
t_one    defb "1",0
t_two    defb "2",0
xplay_fr defb "JOUER           ",0
xplay_en defb "PLAY            ",0
xplay_es defb "JUGAR           ",0
xplay_it defb "GIOCA           ",0
xplay_de defb "SPIELEN         ",0
xlang_fr defb "LANGUE  FRANCAIS",0
xlang_en defb "LANGUAGE ENGLISH",0
xlang_es defb "IDIOMA  ESPANOL ",0
xlang_it defb "LINGUA  ITALIANO",0
xlang_de defb "SPRACHE DEUTSCH ",0
xhi_fr   defb "MEILLEUR SCORE",0
xhi_en   defb "HIGH SCORE",0
xhi_es   defb "MEJOR PUNTUACION",0
xhi_it   defb "RECORD",0
xhi_de   defb "BESTWERT",0
xh1_fr   defb "ESPACE OU FIRE = VALIDER",0
xh1_en   defb "SPACE OR FIRE = SELECT",0
xh1_es   defb "ESPACIO O FIRE = ELEGIR",0
xh1_it   defb "SPAZIO O FIRE = SCEGLI",0
xh1_de   defb "LEERTASTE ODER FIRE = OK",0
xh2_fr   defb "P = PAUSE   C = CREDITS",0
xh2_en   defb "P = PAUSE   C = CREDITS",0
xh2_es   defb "P = PAUSA   C = CREDITOS",0
xh2_it   defb "P = PAUSA   C = CREDITI",0
xh2_de   defb "P = PAUSE   C = CREDITS",0
xh3_fr   defb "ESC+PAUSE = MENU",0
xh3_en   defb "ESC+PAUSE = MENU",0
xh3_es   defb "ESC+PAUSA = MENU",0
xh3_it   defb "ESC+PAUSA = MENU",0
xh3_de   defb "ESC+PAUSE = MENUE",0
xj1_fr   defb "JOUEUR 1 : ",0
xj1_en   defb "PLAYER 1 : ",0
xj1_es   defb "JUGADOR 1 : ",0
xj1_it   defb "GIOCATORE 1 : ",0
xj1_de   defb "SPIELER 1 : ",0
xj2_fr   defb "JOUEUR 2 : ",0
xj2_en   defb "PLAYER 2 : ",0
xj2_es   defb "JUGADOR 2 : ",0
xj2_it   defb "GIOCATORE 2 : ",0
xj2_de   defb "SPIELER 2 : ",0
xd0_fr   defb "TOUCHES ZQSD",0
xd0_en   defb "WASD KEYS",0
xd0_es   defb "TECLAS WASD",0
xd0_it   defb "TASTI WASD",0
xd0_de   defb "TASTEN WASD",0
xd1_fr   defb "TOUCHES FLECHEES",0
xd1_en   defb "ARROW KEYS",0
xd1_es   defb "CURSORES",0
xd1_it   defb "FRECCE",0
xd1_de   defb "PFEILTASTEN",0
xd2      defb "JOYSTICK 1",0
xd3      defb "JOYSTICK 2",0
xrnd_fr  defb "ROUNDS : ",0
xrnd_es  defb "RONDAS : ",0
xrnd_it  defb "ROUND : ",0
xrnd_de  defb "RUNDEN : ",0
nround   defb 9                ; manches a deux joueurs  1 a 9
winner   defb 0                ; 0 aucun  1 ou 2 joueur  3 egalite
wsc      defs 6                ; score du vainqueur
t_cup    defb "#",0            ; coupe
xv1_fr   defb "JOUEUR 1",0
xv1_en   defb "PLAYER 1",0
xv1_es   defb "JUGADOR 1",0
xv1_it   defb "GIOCATORE 1",0
xv1_de   defb "SPIELER 1",0
xv2_fr   defb "JOUEUR 2",0
xv2_en   defb "PLAYER 2",0
xv2_es   defb "JUGADOR 2",0
xv2_it   defb "GIOCATORE 2",0
xv2_de   defb "SPIELER 2",0
xvd_fr   defb "EGALITE",0
xvd_en   defb "DRAW",0
xvd_es   defb "EMPATE",0
xvd_it   defb "PAREGGIO",0
xvd_de   defb "UNENTSCHIEDEN",0
xabs_fr  defb "ABSENT",0
xabs_en  defb "NONE",0
xabs_es  defb "AUSENTE",0
xabs_it  defb "ASSENTE",0
xabs_de  defb "KEINER",0
xend_fr  defb " FIN ",0
xend_en  defb " END ",0
xend_it  defb " FINE ",0
xend_de  defb " ENDE ",0
xpl1_fr  defb "1 JOUEUR        ",0
xpl1_en  defb "1 PLAYER        ",0
xpl1_es  defb "1 JUGADOR       ",0
xpl1_it  defb "1 GIOCATORE     ",0
xpl1_de  defb "1 SPIELER       ",0
xpl2_fr  defb "2 JOUEURS       ",0
xpl2_en  defb "2 PLAYERS       ",0
xpl2_es  defb "2 JUGADORES     ",0
xpl2_it  defb "2 GIOCATORI     ",0
xpl2_de  defb "2 SPIELER       ",0
xw1_fr   defb " JOUEUR 1 GAGNE ",0
xw1_en   defb " PLAYER 1 WINS ",0
xw1_es   defb " GANA JUGADOR 1 ",0
xw1_it   defb " VINCE GIOCATORE 1 ",0
xw1_de   defb " SPIELER 1 GEWINNT ",0
xw2_fr   defb " JOUEUR 2 GAGNE ",0
xw2_en   defb " PLAYER 2 WINS ",0
xw2_es   defb " GANA JUGADOR 2 ",0
xw2_it   defb " VINCE GIOCATORE 2 ",0
xw2_de   defb " SPIELER 2 GEWINNT ",0
xwd_fr   defb " EGALITE ",0
xwd_en   defb " DRAW ",0
xwd_es   defb " EMPATE ",0
xwd_it   defb " PAREGGIO ",0
xwd_de   defb " UNENTSCHIEDEN ",0
xpla0_fr defb "PLASTRON  NON   ",0
xpla0_en defb "OVERLAY  OFF    ",0
xpla0_es defb "PLANTILLA  NO   ",0
xpla0_it defb "MASCHERINA  NO  ",0
xpla0_de defb "FOLIE  AUS      ",0
xpla1_fr defb "PLASTRON  OUI   ",0
xpla1_en defb "OVERLAY  ON     ",0
xpla1_es defb "PLANTILLA  SI   ",0
xpla1_it defb "MASCHERINA  SI  ",0
xpla1_de defb "FOLIE  AN       ",0
xpause_fr defb "PAUSE",0
xpause_es defb "PAUSA",0
; ============================================================
; Generique  le texte monte d une ligne a chaque tour
; ============================================================
cred_enter
         ld hl,pal_black
         call set_pal
         di                    ; couleurs  entete  titre  texte
         ld hl,rt_cred
         ld de,rt_ram
         ld bc,13
         ldir
         ld a,1
         ld (rt_on),a
         ei
         call cls
         call unrle_top
         ld hl,fr_cred
         call frame
         ld a,(lang)           ; texte de la langue
         add a,a
         ld l,a
         ld h,0
         ld de,cred_tab
         add hl,de
         ld a,(hl)
         inc hl
         ld h,(hl)
         ld l,a
         ld (cr_ptr),hl
         xor a
         ld (cr_cy),a
         ld (cr_end),a
         ld (kedge),a
         ld a,&FF              ; touches tenues ignorees
         ld (kprev),a
         ld a,6                ; musique du titre
         ld (mus_req),a
         ld a,S_CRED
         ld (state),a
         ret

st_cred
         ld a,(kedge)          ; feu  ESC ou C  retour au menu
         and &D0
         jp nz,menu_enter
         call cr_scroll
         call cr_row
         ret nz
         jp menu_enter

cr_scroll                      ; lignes 91 a 246 remontees d une ligne  octets 1 a 62
         ld a,90
qcs_1
         push af
         call getline
         inc hl
         ex de,hl
         pop af
         push af
         inc a
         call getline
         inc hl
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         pop af
         inc a
         cp 246
         jp nz,qcs_1
         ret

cr_row                         ; nouvelle ligne 246  NZ tant que le generique continue
         ld a,246
         call getline
         push hl
         inc hl
         ld (hl),0
         ld d,h
         ld e,l
         inc de
         ld bc,61
         ldir
         pop hl
         ld a,(cr_end)
         or a
         jp nz,qcr_t
         ld de,(cr_ptr)
         ld a,(de)
         or a
         jr nz,qcr_1
         ld a,1                ; fin du texte  on laisse tout sortir
         ld (cr_end),a
         ld a,160
         ld (cr_tail),a
         jp qcr_t
qcr_1
         ld c,a                ; C = masque du stylo
         ld a,(cr_cy)
         cp 8
         jr nc,qcr_n
         inc de                ; longueur du texte
         push de
         ld b,0
qcr_2
         ld a,(de)
         or a
         jr z,qcr_3
         inc b
         inc de
         jr qcr_2
qcr_3
         pop de
         ld a,32               ; centre  X = 32 - longueur
         sub b
         add a,l
         ld l,a
qcr_4
         ld a,(de)
         or a
         jr z,qcr_n
         push de
         push hl
         sub 32                ; ligne du dessin
         ld l,a
         ld h,0
         add hl,hl
         add hl,hl
         add hl,hl
         ld de,font8
         add hl,de
         ld a,(cr_cy)
         add a,l
         ld l,a
         jr nc,qcr_5
         inc h
qcr_5
         ld a,(hl)
         pop hl
         ld e,a
         and &F0               ; 4 pixels de gauche
         ld d,a
         rrca
         rrca
         rrca
         rrca
         or d
         and c
         ld (hl),a
         inc hl
         ld a,e                ; 4 pixels de droite
         and &0F
         ld d,a
         rlca
         rlca
         rlca
         rlca
         or d
         and c
         ld (hl),a
         inc hl
         pop de
         inc de
         jr qcr_4
qcr_n
         ld a,(cr_cy)          ; 8 lignes de dessin puis 2 vides
         inc a
         cp 10
         jr c,qcr_6
         ld de,(cr_ptr)        ; ligne de texte suivante
         inc de
qcr_7
         ld a,(de)
         inc de
         or a
         jr nz,qcr_7
         ld (cr_ptr),de
         xor a
qcr_6
         ld (cr_cy),a
         or 1
         ret
qcr_t
         ld hl,cr_tail         ; Z quand tout est sorti
         dec (hl)
         ret

cr_ptr   defw 0
cr_cy    defb 0
cr_end   defb 0
cr_tail  defb 0
fr_cred  defb 0,84,255,253,6,1     ; un seul cadre
rt_cred                        ; ligne  stylo 1  stylo 2  stylo 3
         defb 3,&55,&4D,&4A    ; entete
         defb 61,&4A,&4C,&4E   ; titre
         defb 121,&53,&4B,&4A  ; cadre cyan  texte blanc  jaune
         defb 255

cred_tab                       ; generique  une liste par langue
         defw cr_fr,cr_en,cr_es,cr_it,cr_de
cr_fr                          ; masque du stylo puis texte
         defb &0F,"REALISATION ET ADAPTATION",0
         defb &FF,"PHILIPPE MOULIN - RETROPOKE",0
         defb &0F,0
         defb &0F,"AVEC LA PRECIEUSE",0
         defb &0F,"COLLABORATION DE",0
         defb &0F,"L'INTELLIGENCE ARTIFICIELLE",0
         defb &0F,"CLAUDE AI ET CHATGPT.",0
         defb &0F,0
         defb &0F,"UN GRAND MERCI AUX CREATEURS",0
         defb &0F,"DU JEU ORIGINAL, SANS QUI",0
         defb &0F,"CETTE AVENTURE N'AURAIT",0
         defb &0F,"JAMAIS EXISTE.",0
         defb &0F,0
         defb &0F,"CE JEU A ETE REALISE",0
         defb &0F,"PAR PASSION, POUR LE PLAISIR",0
         defb &0F,"DE JOUER ET CELUI DE FAIRE",0
         defb &0F,"REVIVRE NOTRE CHER AMSTRAD.",0
         defb &0F,0
         defb &0F,"CE PROGRAMME EST ENTIEREMENT",0
         defb &FF,"GRATUIT.",0
         defb &0F,"TOUTE COMMERCIALISATION",0
         defb &0F,"DE CETTE ADAPTATION",0
         defb &0F,"EST INTERDITE.",0
         defb &0F,0
         defb &FF,"LA PASSION SE PARTAGE,",0
         defb &FF,"ELLE NE SE VEND PAS !",0
         defb &0F,0
         defb &0F,"L'IA MET DU SUCRE,",0
         defb &0F,"LA OU L'HUMAIN METTAIT DU SEL.",0
         defb 0
cr_en                          ; masque du stylo puis texte
         defb &0F,"PROGRAMMING AND ADAPTATION",0
         defb &FF,"PHILIPPE MOULIN - RETROPOKE",0
         defb &0F,0
         defb &0F,"WITH THE PRECIOUS HELP",0
         defb &0F,"OF ARTIFICIAL INTELLIGENCE",0
         defb &0F,"CLAUDE AI AND CHATGPT.",0
         defb &0F,0
         defb &0F,"A BIG THANK YOU TO THE",0
         defb &0F,"CREATORS OF THE ORIGINAL GAME,",0
         defb &0F,"WITHOUT WHOM THIS ADVENTURE",0
         defb &0F,"WOULD NEVER HAVE EXISTED.",0
         defb &0F,0
         defb &0F,"THIS GAME WAS MADE WITH",0
         defb &0F,"PASSION, FOR THE FUN OF",0
         defb &0F,"PLAYING AND OF BRINGING OUR",0
         defb &0F,"BELOVED AMSTRAD BACK TO LIFE.",0
         defb &0F,0
         defb &0F,"THIS PROGRAM IS COMPLETELY",0
         defb &FF,"FREE.",0
         defb &0F,"ANY SALE OF THIS",0
         defb &0F,"ADAPTATION IS FORBIDDEN.",0
         defb &0F,0
         defb &FF,"PASSION IS MEANT TO BE SHARED,",0
         defb &FF,"NOT SOLD !",0
         defb &0F,0
         defb &0F,"AI ADDS THE SUGAR,",0
         defb &0F,"WHERE HUMANS ADDED THE SALT.",0
         defb 0
cr_es                          ; masque du stylo puis texte
         defb &0F,"REALIZACION Y ADAPTACION",0
         defb &FF,"PHILIPPE MOULIN - RETROPOKE",0
         defb &0F,0
         defb &0F,"CON LA VALIOSA COLABORACION",0
         defb &0F,"DE LA INTELIGENCIA ARTIFICIAL",0
         defb &0F,"CLAUDE AI Y CHATGPT.",0
         defb &0F,0
         defb &0F,"MUCHAS GRACIAS A LOS CREADORES",0
         defb &0F,"DEL JUEGO ORIGINAL, SIN LOS",0
         defb &0F,"CUALES ESTA AVENTURA NUNCA",0
         defb &0F,"HABRIA EXISTIDO.",0
         defb &0F,0
         defb &0F,"ESTE JUEGO SE HIZO CON PASION,",0
         defb &0F,"POR EL PLACER DE JUGAR Y DE",0
         defb &0F,"HACER REVIVIR NUESTRO",0
         defb &0F,"QUERIDO AMSTRAD.",0
         defb &0F,0
         defb &0F,"ESTE PROGRAMA ES TOTALMENTE",0
         defb &FF,"GRATUITO.",0
         defb &0F,"QUEDA PROHIBIDA TODA VENTA",0
         defb &0F,"DE ESTA ADAPTACION.",0
         defb &0F,0
         defb &FF,"LA PASION SE COMPARTE,",0
         defb &FF,"NO SE VENDE !",0
         defb &0F,0
         defb &0F,"LA IA PONE EL AZUCAR,",0
         defb &0F,"DONDE EL HUMANO PONIA LA SAL.",0
         defb 0
cr_it                          ; masque du stylo puis texte
         defb &0F,"REALIZZAZIONE E ADATTAMENTO",0
         defb &FF,"PHILIPPE MOULIN - RETROPOKE",0
         defb &0F,0
         defb &0F,"CON LA PREZIOSA COLLABORAZIONE",0
         defb &0F,"DELL'INTELLIGENZA ARTIFICIALE",0
         defb &0F,"CLAUDE AI E CHATGPT.",0
         defb &0F,0
         defb &0F,"UN GRANDE GRAZIE AI CREATORI",0
         defb &0F,"DEL GIOCO ORIGINALE, SENZA I",0
         defb &0F,"QUALI QUESTA AVVENTURA NON",0
         defb &0F,"SAREBBE MAI ESISTITA.",0
         defb &0F,0
         defb &0F,"QUESTO GIOCO E STATO FATTO",0
         defb &0F,"CON PASSIONE, PER IL PIACERE",0
         defb &0F,"DI GIOCARE E DI FAR RIVIVERE",0
         defb &0F,"IL NOSTRO CARO AMSTRAD.",0
         defb &0F,0
         defb &0F,"QUESTO PROGRAMMA E",0
         defb &FF,"COMPLETAMENTE GRATUITO.",0
         defb &0F,"OGNI COMMERCIALIZZAZIONE DI",0
         defb &0F,"QUESTO ADATTAMENTO E VIETATA.",0
         defb &0F,0
         defb &FF,"LA PASSIONE SI CONDIVIDE,",0
         defb &FF,"NON SI VENDE !",0
         defb &0F,0
         defb &0F,"L'IA METTE LO ZUCCHERO,",0
         defb &0F,"DOVE L'UOMO METTEVA IL SALE.",0
         defb 0
cr_de                          ; masque du stylo puis texte
         defb &0F,"UMSETZUNG UND ANPASSUNG",0
         defb &FF,"PHILIPPE MOULIN - RETROPOKE",0
         defb &0F,0
         defb &0F,"MIT DER WERTVOLLEN HILFE",0
         defb &0F,"KUENSTLICHER INTELLIGENZ",0
         defb &0F,"CLAUDE AI UND CHATGPT.",0
         defb &0F,0
         defb &0F,"EIN GROSSES DANKESCHOEN AN DIE",0
         defb &0F,"SCHOEPFER DES ORIGINALSPIELS,",0
         defb &0F,"OHNE DIE ES DIESES ABENTEUER",0
         defb &0F,"NIE GEGEBEN HAETTE.",0
         defb &0F,0
         defb &0F,"DIESES SPIEL ENTSTAND AUS",0
         defb &0F,"LEIDENSCHAFT, AUS FREUDE AM",0
         defb &0F,"SPIELEN UND UM UNSEREN",0
         defb &0F,"GELIEBTEN AMSTRAD NEU ZU",0
         defb &0F,"BELEBEN.",0
         defb &0F,0
         defb &0F,"DIESES PROGRAMM IST VOELLIG",0
         defb &FF,"KOSTENLOS.",0
         defb &0F,"JEDER VERKAUF DIESER",0
         defb &0F,"UMSETZUNG IST VERBOTEN.",0
         defb &0F,0
         defb &FF,"LEIDENSCHAFT TEILT MAN,",0
         defb &FF,"MAN VERKAUFT SIE NICHT !",0
         defb &0F,0
         defb &0F,"DIE KI GIBT DEN ZUCKER,",0
         defb &0F,"WO DER MENSCH DAS SALZ GAB.",0
         defb 0

menu_top                       ; haut du menu  80 lignes compressees
         defb &FF,&00,&D9,&00,&00,&11,&80,&FF,&00,&CC,&B8,&00,&82,&FF,&00,&88
         defb &B6,&00,&00,&11,&80,&FF,&02,&88,&FF,&CC,&B6,&00,&06,&33,&11,&99
         defb &88,&44,&88,&44,&B6,&00,&06,&33,&11,&BB,&FF,&FF,&88,&44,&B6,&00
         defb &06,&33,&11,&BB,&FF,&FF,&88,&44,&9B,&00,&00,&10,&8B,&F0,&00,&80
         defb &87,&00,&07,&40,&33,&99,&BB,&FF,&FF,&88,&CC,&89,&00,&00,&70,&8A
         defb &F0,&81,&00,&00,&10,&8B,&F0,&01,&80,&30,&87,&F0,&07,&11,&99,&DD
         defb &FF,&FF,&88,&CC,&70,&87,&F0,&00,&00,&8B,&F0,&81,&00,&00,&10,&8B
         defb &F0,&01,&C0,&30,&87,&F0,&06,&00,&CC,&DD,&FF,&FF,&88,&CC,&88,&F0
         defb &00,&00,&8B,&F0,&81,&00,&00,&10,&8B,&F0,&01,&E0,&10,&87,&F0,&01
         defb &80,&CC,&80,&FF,&01,&33,&88,&87,&F0,&01,&E0,&10,&8B,&F0,&92,&00
         defb &87,&F0,&06,&C0,&66,&66,&FF,&FF,&33,&00,&87,&F0,&00,&C0,&A1,&00
         defb &00,&70,&83,&F0,&13,&C0,&F0,&F0,&80,&66,&77,&FF,&FF,&66,&00,&30
         defb &F0,&F0,&C0,&70,&80,&00,&C0,&10,&C0,&91,&00,&00,&01,&8C,&0F,&89
         defb &00,&04,&33,&BB,&FF,&EE,&EE,&89,&00,&00,&03,&8B,&0F,&81,&00,&00
         defb &01,&8C,&0F,&01,&08,&10,&86,&F0,&06,&E0,&11,&99,&FF,&DD,&CC,&30
         defb &86,&F0,&02,&E0,&00,&07,&8B,&0F,&81,&00,&00,&01,&8C,&0F,&01,&08
         defb &30,&87,&F0,&05,&00,&11,&FF,&CC,&00,&70,&87,&F0,&01,&00,&07,&8B
         defb &0F,&81,&00,&00,&01,&8C,&0F,&01,&0C,&00,&87,&F0,&04,&80,&00,&77
         defb &00,&00,&87,&F0,&01,&C0,&01,&8C,&0F,&86,&00,&00,&01,&87,&0F,&01
         defb &0C,&00,&87,&F0,&04,&80,&00,&77,&00,&00,&87,&F0,&01,&80,&00,&8C
         defb &0F,&9F,&00,&00,&77,&BC,&00,&01,&FF,&88,&BA,&00,&02,&32,&F0,&8E
         defb &BA,&00,&02,&30,&F0,&EE,&FF,&00,&E6,&00,&00,&62,&82,&00,&00,&32
         defb &80,&F0,&04,&88,&00,&F8,&F0,&C0,&80,&00,&00,&F8,&81,&F0,&10,&C4
         defb &00,&00,&F0,&F0,&E0,&00,&00,&F8,&F0,&88,&10,&F0,&F0,&00,&00,&65
         defb &94,&00,&01,&11,&C2,&82,&00,&00,&74,&80,&F0,&04,&C4,&00,&F8,&F0
         defb &C4,&80,&00,&00,&F8,&81,&F0,&11,&C4,&00,&32,&F0,&F0,&E1,&00,&00
         defb &F8,&F0,&88,&12,&F0,&F1,&00,&00,&30,&88,&93,&00,&01,&30,&C0,&81
         defb &00,&00,&11,&81,&F0,&04,&E2,&00,&70,&F0,&86,&80,&00,&00,&70,&81
         defb &F0,&11,&80,&00,&74,&F0,&F0,&E1,&00,&00,&70,&F0,&80,&10,&F0,&E1
         defb &08,&00,&30,&C0,&93,&00,&01,&70,&C4,&81,&00,&09,&30,&F0,&C3,&0F
         defb &78,&E0,&00,&F8,&F1,&0C,&80,&00,&16,&78,&F0,&0F,&1E,&F0,&8C,&11
         defb &F0,&F1,&7C,&F1,&00,&00,&F8,&F0,&C4,&10,&F0,&C3,&00,&00,&30,&E2
         defb &93,&00,&01,&F8,&80,&81,&00,&08,&74,&F0,&C6,&00,&78,&E0,&00,&F0
         defb &E1,&81,&00,&16,&F8,&F1,&0C,&12,&F0,&8C,&10,&F0,&E3,&78,&F1,&08
         defb &00,&F0,&F0,&C4,&32,&F0,&C4,&00,&00,&12,&E0,&91,&00,&03,&11,&00
         defb &F0,&80,&81,&00,&08,&74,&F0,&84,&00,&70,&E3,&00,&F0,&E1,&81,&00
         defb &18,&F0,&F1,&08,&12,&F0,&08,&32,&F0,&C3,&78,&F1,&08,&00,&F0,&F0
         defb &C4,&32,&F0,&C4,&00,&00,&10,&F1,&00,&08,&8F,&00,&02,&10,&00,&F0
         defb &82,&00,&08,&F0,&F0,&8C,&00,&0F,&0E,&10,&F0,&E2,&80,&00,&13,&11
         defb &F0,&E1,&00,&03,&0F,&00,&74,&F0,&C7,&78,&F1,&08,&10,&F0,&F0,&C2
         defb &74,&F0,&84,&80,&00,&02,&F0,&10,&88,&8F,&00,&02,&10,&88,&E0,&82
         defb &00,&08,&F0,&F0,&08,&00,&08,&00,&10,&F0,&C2,&80,&00,&02,&10,&F0
         defb &E3,&81,&00,&0C,&F8,&F0,&8D,&78,&F1,&08,&10,&F0,&F0,&C2,&70,&F0
         defb &8C,&80,&00,&02,&74,&10,&88,&8F,&00,&02,&10,&91,&80,&82,&00,&02
         defb &F0,&F0,&08,&80,&00,&02,&10,&F0,&C2,&80,&00,&02,&10,&F0,&E3,&81
         defb &00,&0C,&F0,&F0,&0D,&78,&F1,&08,&12,&F0,&F0,&C2,&70,&F0,&0C,&80
         defb &00,&02,&33,&32,&88,&8F,&00,&01,&12,&C0,&82,&00,&03,&10,&F0,&F1
         defb &08,&80,&00,&02,&30,&F0,&C4,&80,&00,&00,&30,&80,&F0,&0F,&E2,&00
         defb &11,&F0,&E1,&09,&F8,&E1,&08,&30,&F0,&F6,&E0,&F8,&F1,&08,&81,&00
         defb &01,&30,&80,&8F,&00,&02,&32,&C0,&74,&81,&00,&02,&10,&F0,&E1,&81
         defb &00,&02,&30,&F0,&84,&80,&00,&00,&30,&80,&F0,&0F,&C2,&00,&10,&F0
         defb &E1,&09,&F8,&E1,&08,&74,&F0,&B6,&E1,&F0,&F1,&08,&80,&00,&02,&E2
         defb &30,&80,&8F,&00,&02,&12,&C0,&F0,&81,&00,&02,&10,&F0,&E1,&81,&00
         defb &02,&74,&F0,&84,&80,&00,&00,&30,&80,&F0,&0F,&C6,&00,&10,&F0,&F1
         defb &F8,&F0,&E1,&00,&74,&F0,&BE,&F1,&F0,&E1,&08,&80,&00,&02,&F1,&30
         defb &80,&8F,&00,&02,&10,&D1,&E0,&81,&00,&02,&34,&F0,&C2,&81,&00,&02
         defb &70,&F0,&88,&80,&00,&06,&70,&F0,&8F,&0F,&0C,&00,&30,&81,&F0,&07
         defb &E3,&00,&F8,&F0,&1F,&F0,&F0,&C3,&81,&00,&02,&70,&B8,&88,&8F,&00
         defb &02,&01,&D4,&E0,&81,&00,&02,&74,&F0,&C6,&81,&00,&02,&70,&F0,&08
         defb &80,&00,&06,&70,&F0,&88,&0C,&00,&00,&30,&81,&F0,&07,&E3,&00,&F8
         defb &F0,&1B,&F0,&F0,&C3,&81,&00,&02,&70,&B0,&02,&8F,&00,&02,&C8,&B2
         defb &C0,&81,&00,&02,&70,&F0,&C6,&81,&00,&02,&70,&F0,&08,&80,&00,&02
         defb &70,&F0,&08,&80,&00,&00,&30,&81,&F0,&07,&C3,&00,&F8,&F1,&19,&F0
         defb &F0,&C2,&81,&00,&02,&30,&E6,&20,&8F,&00,&01,&68,&31,&82,&00,&1F
         defb &F8,&F0,&84,&00,&70,&F0,&00,&F0,&E1,&08,&10,&F0,&00,&70,&F1,&08
         defb &10,&F0,&00,&70,&F0,&0F,&1F,&F0,&C2,&00,&F0,&E1,&01,&F0,&F0,&86
         defb &82,&00,&01,&C0,&60,&8F,&00,&00,&68,&82,&00,&20,&01,&F8,&F0,&8C
         defb &00,&78,&F1,&00,&F0,&E1,&00,&30,&F0,&08,&F8,&E1,&00,&12,&F0,&08
         defb &70,&F1,&0E,&1D,&F0,&C2,&00,&F0,&E3,&01,&F0,&F0,&84,&83,&00,&00
         defb &E8,&8F,&00,&02,&F8,&00,&C2,&80,&00,&20,&01,&F8,&F0,&8C,&00,&F0
         defb &E1,&00,&F0,&E1,&00,&34,&F1,&08,&F0,&E1,&00,&30,&F0,&08,&70,&E1
         defb &00,&10,&F0,&C6,&00,&F0,&C2,&01,&F0,&F0,&84,&81,&00,&02,&31,&00
         defb &E0,&8F,&00,&02,&F8,&12,&C0,&80,&00,&01,&01,&7C,&81,&F0,&01,&C2
         defb &10,&81,&F0,&01,&E1,&00,&81,&F0,&0E,&F1,&00,&F0,&E1,&00,&10,&F0
         defb &C0,&11,&F0,&E2,&00,&78,&F0,&88,&81,&00,&02,&30,&99,&E0,&8F,&00
         defb &02,&78,&30,&C0,&80,&00,&01,&01,&3E,&80,&F0,&02,&F1,&CE,&32,&81
         defb &F0,&01,&E3,&10,&81,&F0,&0E,&E1,&10,&F0,&E1,&00,&30,&F0,&C4,&32
         defb &F0,&C2,&00,&78,&F0,&08,&81,&00,&02,&30,&90,&E0,&8F,&00,&02,&70
         defb &30,&80,&80,&00,&01,&01,&0F,&80,&F0,&02,&E3,&0C,&74,&81,&F0,&01
         defb &E2,&30,&81,&F0,&0E,&E2,&32,&F0,&E3,&00,&74,&F0,&C6,&74,&F0,&C6
         defb &00,&78,&F1,&08,&81,&00,&02,&30,&D0,&E0,&8F,&00,&02,&34,&74,&88
         defb &81,&00,&82,&0F,&01,&08,&07,&81,&0F,&01,&0E,&07,&81,&0F,&0D,&0E
         defb &07,&0F,&0E,&00,&0F,&0F,&0C,&0F,&0F,&0E,&00,&0F,&0F,&82,&00,&02
         defb &10,&D1,&E2,&8F,&00,&01,&32,&74,&82,&00,&00,&01,&80,&0F,&01,&0C
         defb &00,&82,&0F,&01,&0C,&07,&81,&0F,&0D,&0C,&07,&0F,&0C,&00,&0F,&0F
         defb &0C,&0F,&0F,&0C,&00,&07,&0E,&83,&00,&01,&D0,&C4,&8F,&00,&02,&01
         defb &EA,&62,&A5,&00,&01,&62,&50,&8F,&00,&03,&11,&80,&CC,&EA,&A5,&00
         defb &02,&60,&23,&10,&8F,&00,&02,&C4,&88,&E2,&A5,&00,&02,&70,&22,&30
         defb &8F,&00,&02,&E0,&11,&E2,&82,&00,&81,&F0,&09,&88,&10,&F0,&E0,&00
         defb &00,&30,&F0,&E0,&10,&82,&F0,&01,&80,&70,&81,&F0,&01,&E2,&10,&81
         defb &F0,&00,&C4,&80,&00,&02,&70,&88,&78,&8F,&00,&02,&F1,&10,&E2,&81
         defb &00,&00,&33,&81,&F0,&09,&80,&13,&F0,&E1,&00,&00,&34,&F0,&E2,&11
         defb &82,&F0,&01,&88,&7C,&81,&F0,&01,&E2,&13,&81,&F0,&00,&E2,&80,&00
         defb &02,&70,&88,&F0,&8F,&00,&02,&F0,&10,&E2,&81,&00,&00,&74,&81,&F0
         defb &09,&C0,&03,&F0,&E3,&00,&00,&3C,&F0,&C7,&03,&82,&F0,&01,&00,&3C
         defb &81,&F0,&01,&C2,&03,&81,&F0,&00,&E0,&80,&00,&02,&70,&90,&F1,&8F
         defb &00,&02,&F8,&90,&C0,&80,&00,&21,&01,&F0,&F0,&8F,&0F,&F8,&E2,&11
         defb &F0,&C6,&30,&80,&74,&F0,&8E,&11,&F0,&F1,&0F,&3C,&F0,&08,&74,&F0
         defb &C7,&0F,&F0,&C2,&11,&F0,&E1,&0F,&7C,&F0,&80,&00,&02,&30,&B2,&E0
         defb &8F,&00,&02,&70,&D4,&C4,&80,&00,&21,&11,&F0,&F0,&08,&01,&F0,&C2
         defb &10,&F0,&84,&34,&80,&70,&F0,&08,&10,&F0,&E3,&04,&34,&F1,&08,&70
         defb &F0,&85,&0D,&F0,&C6,&10,&F0,&E1,&03,&30,&F0,&80,&00,&02,&30,&B0
         defb &E0,&8F,&00,&02,&34,&D1,&91,&80,&00,&27,&10,&F0,&F1,&00,&00,&F0
         defb &C6,&10,&F0,&84,&74,&8C,&70,&F0,&08,&10,&F0,&E2,&00,&30,&E1,&08
         defb &78,&F0,&8C,&00,&F0,&84,&12,&F0,&E3,&00,&30,&F0,&00,&00,&11,&10
         defb &B0,&E2,&8F,&00,&2D,&30,&D1,&98,&88,&00,&00,&36,&F0,&E1,&00,&01
         defb &0F,&0C,&30,&F0,&84,&78,&8C,&F8,&F1,&08,&32,&F0,&C2,&00,&07,&0F
         defb &00,&F0,&F0,&08,&01,&0F,&0C,&30,&F0,&C2,&00,&70,&F1,&00,&00,&10
         defb &11,&F4,&C4,&8F,&00,&2D,&11,&FF,&10,&80,&00,&00,&36,&F0,&E2,&00
         defb &01,&0F,&08,&30,&F0,&8C,&F8,&88,&F0,&F1,&08,&30,&F0,&C6,&00,&03
         defb &0E,&00,&F0,&F1,&08,&01,&0D,&08,&30,&F0,&C6,&00,&70,&F1,&00,&00
         defb &32,&88,&F7,&88,&90,&00,&07,&33,&30,&C4,&00,&00,&3E,&F0,&C2,&81
         defb &00,&0A,&30,&F0,&89,&F0,&08,&F0,&E1,&00,&30,&F0,&86,&81,&00,&02
         defb &F0,&F1,&08,&80,&00,&0A,&30,&F0,&86,&00,&70,&E1,&00,&00,&30,&80
         defb &80,&92,&00,&04,&30,&C4,&00,&00,&1E,&80,&F0,&0B,&F1,&00,&00,&74
         defb &F0,&38,&F0,&95,&F0,&E3,&00,&74,&80,&F0,&02,&C0,&00,&10,&80,&F0
         defb &0C,&F1,&00,&00,&70,&F0,&84,&11,&F0,&E3,&00,&00,&30,&80,&91,&00
         defb &06,&11,&00,&30,&C0,&00,&00,&1F,&81,&F0,&0A,&88,&00,&70,&F1,&7C
         defb &F0,&D4,&F0,&E3,&00,&70,&80,&F0,&02,&C4,&00,&32,&80,&F0,&03,&F1
         defb &00,&00,&F8,&81,&F0,&06,&C3,&00,&00,&30,&80,&11,&80,&8F,&00,&07
         defb &10,&E0,&32,&C0,&00,&00,&07,&F8,&80,&F0,&0A,&80,&00,&70,&E1,&78
         defb &F0,&F6,&F0,&C3,&00,&70,&80,&F0,&02,&84,&00,&32,&80,&F0,&03,&E1
         defb &00,&00,&F8,&81,&F0,&06,&0E,&00,&00,&30,&80,&70,&80,&8F,&00,&07
         defb &11,&F0,&98,&91,&00,&00,&07,&1E,&80,&F0,&02,&C0,&00,&F8,&82,&F0
         defb &0E,&C6,&01,&F0,&F0,&0F,&0F,&0C,&00,&74,&F0,&C3,&0F,&0F,&00,&01
         defb &81,&F0,&07,&E3,&0E,&00,&11,&B8,&98,&F0,&88,&90,&00,&0B,&F0,&D5
         defb &90,&88,&00,&03,&0F,&0F,&1E,&F0,&C0,&00,&83,&F0,&19,&86,&11,&F0
         defb &F1,&0F,&0F,&08,&00,&74,&F0,&C7,&0F,&0E,&00,&11,&F0,&F1,&0F,&0F
         defb &4F,&0C,&00,&10,&B2,&30,&F0,&91,&00,&0B,&F8,&C0,&98,&80,&00,&00
         defb &01,&0F,&1E,&F0,&C2,&00,&83,&F0,&0A,&84,&11,&F0,&E1,&0F,&0C,&00
         defb &00,&70,&F0,&84,&80,&00,&0B,&11,&F0,&E1,&0F,&0F,&0E,&00,&00,&30
         defb &88,&74,&E0,&91,&00,&03,&70,&E0,&10,&C4,&81,&00,&03,&1E,&F0,&C2
         defb &00,&80,&F0,&06,&78,&F0,&F0,&8C,&11,&F0,&E1,&81,&00,&02,&70,&F0
         defb &84,&80,&00,&0B,&10,&F0,&E3,&0F,&0F,&0C,&00,&00,&34,&88,&70,&E0
         defb &91,&00,&22,&32,&F1,&10,&C0,&00,&70,&E2,&00,&36,&F0,&C2,&11,&F0
         defb &F0,&C3,&3C,&F0,&F0,&08,&10,&F0,&E3,&00,&32,&F1,&00,&70,&F0,&08
         defb &00,&F0,&C0,&10,&F0,&C2,&82,&00,&03,&70,&80,&F8,&C4,&93,&00,&20
         defb &10,&C0,&00,&F8,&E2,&00,&34,&F0,&C6,&11,&F0,&F0,&8F,&34,&F0,&F1
         defb &08,&10,&F0,&C2,&00,&34,&F1,&00,&F8,&F0,&08,&11,&F0,&C4,&32,&F0
         defb &C6,&82,&00,&00,&70,&96,&00,&20,&11,&C0,&00,&F8,&E0,&00,&7C,&F0
         defb &86,&10,&F0,&F0,&0E,&34,&F0,&F1,&08,&10,&F0,&C2,&00,&70,&E1,&00
         defb &F8,&F1,&08,&10,&F0,&84,&30,&F0,&C4,&82,&00,&00,&71,&95,&00,&04
         defb &32,&C2,&C0,&01,&7C,&81,&F0,&09,&0C,&10,&F0,&E1,&0C,&16,&F0,&E3
         defb &00,&32,&81,&F0,&01,&E3,&00,&82,&F0,&03,&8C,&74,&F0,&C4,&82,&00
         defb &02,&62,&70,&80,&93,&00,&04,&74,&F1,&40,&01,&3E,&80,&F0,&0A,&E3
         defb &08,&30,&F0,&E3,&08,&16,&F0,&E3,&00,&70,&81,&F0,&01,&C2,&32,&82
         defb &F0,&03,&08,&F0,&F0,&C6,&82,&00,&02,&40,&F0,&E2,&93,&00,&04,&70
         defb &F0,&44,&00,&1F,&80,&FF,&0A,&8F,&08,&33,&FF,&CF,&00,&17,&FF,&CF
         defb &00,&7B,&81,&FF,&01,&CE,&32,&82,&FF,&03,&09,&F7,&FF,&86,&82,&00
         defb &02,&76,&F0,&E2,&93,&00,&04,&30,&F0,&B2,&88,&07,&80,&0F,&09,&0E
         defb &00,&07,&0F,&0E,&00,&07,&0F,&0E,&01,&82,&0F,&00,&0C,&83,&0F,&03
         defb &03,&0F,&0F,&0C,&81,&00,&03,&10,&B2,&F0,&80,&94,&00,&03,&F0,&00
         defb &CC,&03,&80,&0F,&09,&0C,&00,&07,&0F,&0C,&00,&03,&0F,&0E,&01,&82
         defb &0F,&01,&08,&07,&82,&0F,&03,&03,&0F,&0F,&0C,&81,&00,&02,&60,&11
         defb &F1,&97,&00,&01,&44,&01,&80,&0F,&0A,&08,&00,&03,&0F,&08,&00,&03
         defb &0F,&0C,&00,&07,&81,&0F,&01,&08,&07,&81,&0F,&04,&0E,&03,&0F,&0F
         defb &08,&81,&00,&00,&62,&FF,&00,&88,&00

font8                          ; police 8 x 8  codes 32 a 90
         defb &00,&00,&00,&00,&00,&00,&00,&00
         defb &18,&18,&18,&18,&18,&00,&18,&00
         defb &00,&00,&00,&00,&00,&00,&00,&00
         defb &7E,&7E,&7E,&3C,&18,&18,&3C,&00
         defb &18,&3E,&78,&3C,&1E,&7C,&18,&00
         defb &00,&00,&00,&00,&00,&00,&00,&00
         defb &00,&00,&00,&00,&00,&00,&00,&00
         defb &18,&18,&30,&00,&00,&00,&00,&00
         defb &0C,&18,&30,&30,&30,&18,&0C,&00
         defb &30,&18,&0C,&0C,&0C,&18,&30,&00
         defb &18,&3C,&7E,&66,&7E,&3C,&18,&00
         defb &00,&18,&18,&7E,&18,&18,&00,&00
         defb &00,&00,&00,&00,&38,&18,&30,&00
         defb &00,&00,&00,&7E,&00,&00,&00,&00
         defb &00,&00,&00,&00,&00,&38,&38,&00
         defb &06,&06,&0C,&18,&30,&60,&60,&00
         defb &3C,&66,&6E,&7E,&76,&66,&3C,&00
         defb &18,&38,&18,&18,&18,&18,&3C,&00
         defb &3C,&66,&06,&1C,&30,&60,&7E,&00
         defb &7C,&06,&06,&3C,&06,&06,&7C,&00
         defb &0C,&1C,&3C,&6C,&7E,&0C,&0C,&00
         defb &7E,&60,&7C,&06,&06,&66,&3C,&00
         defb &1C,&30,&60,&7C,&66,&66,&3C,&00
         defb &7E,&06,&0C,&18,&30,&30,&30,&00
         defb &3C,&66,&66,&3C,&66,&66,&3C,&00
         defb &3C,&66,&66,&3E,&06,&0C,&38,&00
         defb &00,&38,&38,&00,&38,&38,&00,&00
         defb &00,&00,&00,&00,&00,&00,&00,&00
         defb &0C,&18,&30,&60,&30,&18,&0C,&00
         defb &00,&00,&7E,&00,&7E,&00,&00,&00
         defb &30,&18,&0C,&06,&0C,&18,&30,&00
         defb &3C,&66,&06,&0C,&18,&00,&18,&00
         defb &3C,&66,&7C,&78,&7C,&66,&3C,&00
         defb &3C,&66,&66,&7E,&66,&66,&66,&00
         defb &7C,&66,&66,&7C,&66,&66,&7C,&00
         defb &3C,&66,&60,&60,&60,&66,&3C,&00
         defb &78,&6C,&66,&66,&66,&6C,&78,&00
         defb &7E,&60,&60,&7C,&60,&60,&7E,&00
         defb &7E,&60,&60,&7C,&60,&60,&60,&00
         defb &3C,&66,&60,&7E,&66,&66,&3E,&00
         defb &66,&66,&66,&7E,&66,&66,&66,&00
         defb &3C,&18,&18,&18,&18,&18,&3C,&00
         defb &1E,&0C,&0C,&0C,&0C,&6C,&38,&00
         defb &66,&6C,&78,&70,&78,&6C,&66,&00
         defb &60,&60,&60,&60,&60,&60,&7E,&00
         defb &66,&7E,&7E,&7E,&66,&66,&66,&00
         defb &66,&66,&76,&7E,&6E,&66,&66,&00
         defb &3C,&66,&66,&66,&66,&66,&3C,&00
         defb &7C,&66,&66,&7C,&60,&60,&60,&00
         defb &3C,&66,&66,&66,&7E,&6C,&3E,&00
         defb &7C,&66,&66,&7C,&78,&6C,&66,&00
         defb &3E,&60,&60,&3C,&06,&06,&7C,&00
         defb &7E,&18,&18,&18,&18,&18,&18,&00
         defb &66,&66,&66,&66,&66,&66,&3C,&00
         defb &66,&66,&66,&66,&66,&3C,&18,&00
         defb &66,&66,&66,&7E,&7E,&7E,&3C,&00
         defb &66,&66,&3C,&18,&3C,&66,&66,&00
         defb &66,&66,&3C,&18,&18,&18,&18,&00
         defb &7E,&06,&0C,&18,&30,&60,&7E,&00

gen_list                       ; forme et echelle  sac 6 8 10 13 16  puissance 24  fantome 20
         defb 0,6,0,8,0,10,0,13,0,16,1,24,2,20
pen2_tab                       ; plan B pour le pixel 0 1 2 3
         defb &08,&04,&02,&01

; ============================================================
; Zone des sprites fabriques au demarrage  environ 8 Ko apres le code
; ============================================================
SPR_AREA
fin
