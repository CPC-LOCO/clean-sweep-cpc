; CLEAN SWEEP CPC - CHARGEUR DISQUETTE
; page de presentation compressee  message d attente pendant son chargement
; decompactee dans l ecran  puis le jeu compresse  decompacte en &1000
GLOAD    equ &2395             ; adresse du jeu compresse  recalculee par build
         org &8000
         ld hl,&ABFF           ; reinitialise la ROM 7 du lecteur de disquette
         ld de,&0040           ; sinon les lectures partent vers la cassette
         ld c,7
         call &BCCE
         ld a,&FF              ; pas de messages du lecteur
         call &BC6B
         xor a                 ; MODE 0
         call &BC0E
         ld hl,ld_inks         ; stylos 0 a 15
         xor a
ld_1
         push af
         ld b,(hl)
         ld c,b
         push hl
         call &BC32
         pop hl
         inc hl
         pop af
         inc a
         cp 16
         jr nz,ld_1
         ld bc,0               ; bordure noire
         call &BC38
         ld a,15               ; message d attente en blanc
         call &BB90
         ld hl,&060D           ; colonne 6  ligne 13
         call &BB75
         ld hl,ld_msg
ld_m
         ld a,(hl)
         or a
         jr z,ld_m2
         call &BB5A
         inc hl
         jr ld_m
ld_m2
         ld hl,ld_scr          ; page compressee en &4000
         ld b,10
         ld de,&9000
         call &BC77
         jr nc,ld_2
         ld hl,&4000
         call &BC83
         call &BC7A
         ld hl,&4000           ; decompactage dans l ecran
         ld de,&C000
         call unlz
ld_2
         ld hl,ld_game         ; le jeu compresse  decompacte sur place vers &1000
         ld b,11
         ld de,&9000
         call &BC77
         ret nc
         ld hl,GLOAD
         call &BC83
         call &BC7A
         ld hl,GLOAD
         ld de,&1000
         call unlz
         di
         ld bc,&FA7E           ; moteur du lecteur arrete
         xor a
         out (c),a
         jp &1000

unlz                           ; HL = donnees compressees  DE = destination
         ld a,(hl)
         inc hl
         cp &80
         jr nc,ulz_m
         ld c,a                ; A + 1 octets recopies tels quels
         ld b,0
         inc bc
         ldir
         jr unlz
ulz_m
         cp &FF                ; fin
         ret z
         cp &C0
         jr nc,ulz_f
         and &3F               ; copie courte  distance sur 1 octet
         add a,2
         ld c,a
         ld a,(hl)
         inc hl
         push hl
         ld l,a
         ld h,0
         jr ulz_c
ulz_f
         and &3F               ; copie longue  distance sur 2 octets
         add a,3
         push af
         ld c,(hl)
         inc hl
         ld b,(hl)
         inc hl
         pop af
         push hl
         ld h,b
         ld l,c
         ld c,a
ulz_c
         ld a,e                ; source = destination - distance
         sub l
         ld l,a
         ld a,d
         sbc a,h
         ld h,a
         dec hl
         ld b,0
         ldir
         pop hl
         jr unlz

ld_inks
         defb 0,1,6,2,12,4,10,15     ; palette de la page de presentation
         defb 11,5,13,20,24,8,25,26
ld_msg   defb "LOADING...",0
ld_scr   defb "CSWEEP.SCZ"
ld_game  defb "CSWGAME.BIZ"
