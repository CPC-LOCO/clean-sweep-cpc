; CLEAN SWEEP GX4000 - DEMARRAGE DE LA CARTOUCHE
; page 0 de la cartouche  vue en &0000 a la mise sous tension
; page 1  la page de presentation  page 2 et 3  le jeu
; pas de systeme  tout est regle ici avant de lancer le jeu en &1000
GLEN     equ 22560             ; longueur du jeu  recalculee par build
         org &0000
         di
         ld bc,&7F88           ; MODE 0  ROM haute coupee  ROM basse  page 0
         out (c),c
         ld sp,&BFF0
         ld bc,&F782           ; PPI  port A en sortie
         out (c),c
         ld bc,&F600
         out (c),c
         ld a,7                ; son muet
         ld c,&3F
         call gb_ay
         ld a,8
         ld c,0
         call gb_ay
         ld a,9
         call gb_ay
         ld a,10
         call gb_ay
         ld hl,gb_crtc         ; CRTC complet  ecran standard 320 x 200
         xor a
gb_1
         ld b,&BC
         ld c,a
         out (c),c
         ld b,&BD
         ld c,(hl)
         out (c),c
         inc hl
         inc a
         cp 16
         jr nz,gb_1
         ld hl,gb_ink          ; 16 stylos et la bordure
         xor a
gb_2
         ld b,&7F
         out (c),a
         ld c,(hl)
         out (c),c
         inc hl
         inc a
         cp 17
         jr nz,gb_2
         ld bc,&DF81           ; ROM haute  page 1  la page de presentation
         out (c),c
         ld bc,&7F80           ; MODE 0  ROM basse et ROM haute
         out (c),c
         ld hl,&C000           ; lue dans la cartouche  ecrite dans l ecran
         ld de,&C000
         ld bc,&4000
         ldir
         ld bc,&DF82           ; le jeu  page 2
         out (c),c
         ld hl,&C000
         ld de,&1000
         ld bc,&4000
         ldir
         ld bc,&DF83           ; la suite du jeu  page 3
         out (c),c
         ld hl,&C000
         ld de,&5000
         ld bc,GLEN-&4000
         ldir
         ld bc,&7F88           ; ROM haute coupee
         out (c),c
         ld d,200              ; page affichee 4 secondes ou jusqu a un bouton
gb_w
         ld b,&F5
gb_v1
         in a,(c)
         rra
         jr c,gb_v1
gb_v2
         in a,(c)
         rra
         jr nc,gb_v2
         call gb_joy
         and &30
         jr nz,gb_go
         dec d
         jr nz,gb_w
gb_go
         ld hl,gb_tr           ; petit relais en memoire vive
         ld de,&BF00
         ld bc,gb_tre-gb_tr
         ldir
         jp &BF00
gb_tr
         ld bc,&7F8C           ; ROM basse coupee  MODE 0 garde
         out (c),c
         jp &1000
gb_tre

gb_ay                          ; A = registre  C = valeur
         ld b,&F4
         out (c),a
         ld b,&F6
         ld a,&C0
         out (c),a
         xor a
         out (c),a
         ld b,&F4
         out (c),c
         ld b,&F6
         ld a,&80
         out (c),a
         xor a
         out (c),a
         ret

gb_joy                         ; A = manettes 1 et 2 reunies
         ld bc,&F40E
         out (c),c
         ld bc,&F6C0
         out (c),c
         ld bc,&F600
         out (c),c
         ld bc,&F792
         out (c),c
         ld bc,&F649
         out (c),c
         ld b,&F4
         in a,(c)
         cpl
         ld e,a
         ld bc,&F646
         out (c),c
         ld b,&F4
         in a,(c)
         cpl
         or e
         ld e,a
         ld bc,&F782
         out (c),c
         ld bc,&F600
         out (c),c
         ld a,e
         ret

gb_crtc
         defb 63,40,46,&8E,38,0,25,30,0,7,0,0,&30,0,0,0
gb_ink                         ; couleurs materielles de la page puis bordure noire
         defb &54,&44,&4C,&55,&5E,&58,&46,&4E
         defb &57,&5D,&40,&53,&4A,&4D,&43,&4B
         defb &54
