#!/usr/bin/env python3
# Version GX4000  le jeu adapte aux manettes  a partir de csweep29
import sys, re
src = sys.argv[1] if len(sys.argv) > 1 else '/home/claude/cpc/csweep29.asm'
dst = sys.argv[2] if len(sys.argv) > 2 else '/home/claude/cpc/csweep_gx.asm'
s = open(src).read()
def rep(old, new, n=1):
    global s
    c = s.count(old); assert c == n, (c, old[:80]); s = s.replace(old, new)

rep('; CLEAN SWEEP CPC - ETAPE 27\n', '''; CLEAN SWEEP GX4000 - VERSION CARTOUCHE
; tiree de la version CPC  etape 27
; manettes 1 et 2  bouton 1 valider  bouton 2 pause et generique
; boutons 1 et 2 ensemble  retour au menu
; le menu ne propose que les deux manettes
; CLEAN SWEEP CPC - ETAPE 27
''')
# depart  manette 1 pour le joueur 1  manette 2 pour le joueur 2
rep('''         ld (ctrl),a
         inc a
         ld (ctrl2),a
         ld (nplay),a
         ld (plast),a
''', '''         inc a
         ld (nplay),a
         ld (plast),a
         ld a,2                ; manette 1 pour le joueur 1  manette 2 pour le joueur 2
         ld (ctrl),a
         inc a
         ld (ctrl2),a
''')
# menu  les deux lignes de commande echangent les manettes
i0 = s.index('\nsm_3\n') + 1
i1 = s.index('\nsm_4\n') + 1
s = s[:i0] + '''sm_3
         cp 2
         jr z,sm_3s
         cp 3
         jr nz,sm_4
sm_3s
         ld a,(ctrl)           ; les deux manettes s echangent
         xor 1
         ld (ctrl),a
         ld a,(ctrl2)
         xor 1
         ld (ctrl2),a
         jp menu_items
''' + s[i1:]
# lecture  manettes 1 et 2  bouton 1  bouton 2  les deux ensemble
rep('''         ld a,(kbd+9)          ; joystick  haut bas gauche droite
         and &0F
         ld c,a
         ld a,(kbd+9)          ; feu 1 et feu 2
         and &30
         jr z,sk_2
         set 4,c
sk_2
''', '''         ld a,(kbd+9)          ; manettes 1 et 2  directions
         ld d,a
         ld a,(kbd+6)
         or d
         ld d,a
         and &0F
         ld c,a
         bit 5,d               ; bouton 1  valider
         jr z,sk_2g
         set 4,c
sk_2g
         bit 4,d               ; bouton 2  pause et generique
         jr z,sk_2h
         set 5,c
         set 7,c
sk_2h
         ld a,(kbd+9)          ; boutons 1 et 2 ensemble  retour au menu
         and &30
         cp &30
         jr z,sk_2i
         ld a,(kbd+6)
         and &30
         cp &30
         jr nz,sk_2
sk_2i
         set 6,c
sk_2
''')
# en jeu  boutons 1 et 2 ensemble  menu tout de suite
rep('''         ld a,(kedge)
         bit 5,a
         ret z
         xor a
         ld (kedge),a
         ld b,8                ; son coupe
''', '''         ld a,(kedge)
         bit 6,a               ; boutons 1 et 2  retour direct au menu
         jr nz,ip_q0
         bit 5,a
         ret z
         xor a
         ld (kedge),a
         ld b,8                ; son coupe
''')
rep('''ip_q
         call hi_both
         jp menu_enter
''', '''ip_q0
         xor a
         ld (kedge),a
ip_q
         call hi_both
         jp menu_enter
''')
# aide
H = {
 'xh1': ['BOUTON 1 = VALIDER', 'BUTTON 1 = SELECT', 'BOTON 1 = ELEGIR', 'TASTO 1 = SCEGLI', 'KNOPF 1 = OK'],
 'xh2': ['BOUTON 2 = PAUSE ET CREDITS', 'BUTTON 2 = PAUSE AND CREDITS', 'BOTON 2 = PAUSA Y CREDITOS', 'TASTO 2 = PAUSA E CREDITI', 'KNOPF 2 = PAUSE UND CREDITS'],
 'xh3': ['BOUTONS 1 + 2 = MENU', 'BUTTONS 1 + 2 = MENU', 'BOTONES 1 + 2 = MENU', 'TASTI 1 + 2 = MENU', 'KNOPF 1 + 2 = MENUE'],
}
for k, txts in H.items():
    for lg, t in zip(['fr', 'en', 'es', 'it', 'de'], txts):
        assert len(t) <= 30, t
        s, n = re.subn(r'^%s_%s( +)defb ".*",0$' % (k, lg), '%s_%s   defb "%s",0' % (k, lg, t), s, flags=re.M)
        assert n == 1, (k, lg)
open(dst, 'w').write(s)
print('ok')
