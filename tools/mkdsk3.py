#!/usr/bin/env python3
"""Disquette finale  vrais fichiers caches  attribut systeme  et GO.BAS visible
GO.BAS est un programme BASIC en texte  sans en-tete  que le BASIC charge tel quel
mkdsk3.py sortie.dsk NOM.BIN:fichier:charge:exec [...]"""
import sys
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mkdsk
GO = b'10 RUN"CSWEEP"\r\n'
files = []
for spec in sys.argv[2:]:
    name, path, load, exe = spec.split(':')
    data = open(path, 'rb').read()
    files.append((name, mkdsk.amsdos_header(name, data, int(load, 16), int(exe, 16)) + data))
go = GO + b'\x1a' * (128 - len(GO))
files.append(('GO.BAS', go))
d = bytearray(mkdsk.build(files))
order = [0xC1, 0xC6, 0xC2, 0xC7, 0xC3, 0xC8, 0xC4, 0xC9, 0xC5]
def sec(sid): return 512 + order.index(sid) * 512
for s in (0xC1, 0xC2, 0xC3, 0xC4):
    for e in range(16):
        p = sec(s) + e * 32
        if d[p] == 0xE5: continue
        if bytes(d[p + 1:p + 12]) != b'GO      BAS':
            d[p + 10] |= 0x80               # cache dans CAT
open(sys.argv[1], 'wb').write(d)
for s in (0xC1,):
    for e in range(8):
        p = sec(s) + e * 32
        if d[p] != 0xE5: print(bytes(b & 0x7F for b in d[p + 1:p + 12]).decode(), 'cache' if d[p + 10] & 0x80 else 'visible')
