#!/usr/bin/env python3
"""Clean Sweep CPC - fabrication complete
    python3 build.py

1. assemble le jeu (src/csweep.asm)
2. le compresse (tools/lzc.py) et calcule ou le charger pour le decompacter sur place en &1000
3. assemble les chargeurs disquette et cassette avec cette adresse
4. fabrique la disquette (.dsk) et la cassette (.cdt) dans release/
5. fabrique la version GX4000 (manettes) et sa cartouche (.cpr) dans release/

Il suffit de Python 3, aucun module supplementaire.
"""
import os, re, subprocess, sys

ROOT = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.join(ROOT, 'tools')
SRC = os.path.join(ROOT, 'src')
BUILD = os.path.join(ROOT, 'build')
REL = os.path.join(ROOT, 'release')
NAME = 'Clean Sweep (2026)(Retropoke)(M5)'
sys.path.insert(0, TOOLS)
import lzc

def run(*args, out=None):
    r = subprocess.run([sys.executable] + list(args), capture_output=True, text=True)
    if r.returncode:
        print(r.stdout, r.stderr)
        sys.exit('echec : ' + ' '.join(args))
    if out:
        open(out, 'w').write(r.stdout)
    return r.stdout

def asm(src, binf):
    out = run(os.path.join(TOOLS, 'z80asm.py'), src, binf, out=binf[:-4] + '.sym')
    print('  ', os.path.basename(src), '->', out.split('\n')[0])

os.makedirs(BUILD, exist_ok=True)
os.makedirs(REL, exist_ok=True)

print('1. jeu')
game = os.path.join(BUILD, 'csweep.bin')
asm(os.path.join(SRC, 'csweep.asm'), game)

print('2. compression')
data = open(game, 'rb').read()
z = lzc.compress(data)
assert lzc.decompress(z) == data
biz = os.path.join(BUILD, 'CSWGAME.BIZ')
open(biz, 'wb').write(z)
# decompactage sur place  l ecriture en &1000 + ecrit ne doit jamais depasser la lecture
i = w = worst = 0
while z[i] != 0xFF:
    c = z[i]
    if c < 0x80:
        i += 2 + c; w += c + 1
    elif c < 0xC0:
        i += 2; w += (c & 0x3F) + 2
    else:
        i += 3; w += (c & 0x3F) + 3
    worst = max(worst, w - i)
gload = 0x1000 + worst + 16
assert gload + len(z) < 0x8000, 'le jeu compresse deborde sur le chargeur'
print('   %d -> %d octets  charge en &%04X' % (len(data), len(z), gload))

print('3. chargeurs')
loaders = {}
for name in ('loader_disque', 'loader_cassette'):
    t = open(os.path.join(SRC, name + '.asm')).read()
    t = re.sub(r'^GLOAD    equ &[0-9A-F]{4}', 'GLOAD    equ &%04X' % gload, t, flags=re.M)
    a = os.path.join(BUILD, name + '.asm')
    open(a, 'w').write(t)
    loaders[name] = os.path.join(BUILD, name + '.bin')
    asm(a, loaders[name])

scz = os.path.join(SRC, 'data', 'CSWEEP.SCZ')
g = '%04X' % gload

print('4. disquette et cassette')
run(os.path.join(TOOLS, 'mkdsk3.py'), os.path.join(REL, NAME + '.dsk'),
    'CSWEEP.BIN:%s:8000:8000' % loaders['loader_disque'],
    'CSWEEP.SCZ:%s:4000:0' % scz,
    'CSWGAME.BIZ:%s:%s:0' % (biz, g))
run(os.path.join(TOOLS, 'mkcdt.py'), os.path.join(REL, NAME + '.cdt'), '2000',
    'CLEAN SWEEP:%s:8000:8000' % loaders['loader_cassette'],
    'CSWEEP.SCZ:%s:4000:0' % scz,
    'CSWGAME.BIZ:%s:%s:0' % (biz, g))
print('   release/%s.dsk' % NAME)
print('   release/%s.cdt' % NAME)

print('5. cartouche GX4000')
gxa = os.path.join(BUILD, 'csweep_gx.asm')
run(os.path.join(TOOLS, 'build_gx.py'), os.path.join(SRC, 'csweep.asm'), gxa)
gxb = os.path.join(BUILD, 'csweep_gx.bin')
asm(gxa, gxb)
glen = len(open(gxb, 'rb').read())
assert 16384 < glen <= 32768, 'le jeu doit tenir dans les pages 2 et 3'
t = open(os.path.join(SRC, 'cartouche_gx4000.asm')).read()
t = re.sub(r'^GLEN     equ \d+', 'GLEN     equ %d' % glen, t, flags=re.M)
boot = os.path.join(BUILD, 'cartouche_gx4000.asm')
open(boot, 'w').write(t)
bootb = os.path.join(BUILD, 'cartouche_gx4000.bin')
asm(boot, bootb)
run(os.path.join(TOOLS, 'mkcpr.py'), os.path.join(REL, NAME + '(GX4000).cpr'),
    bootb, os.path.join(SRC, 'data', 'CSWEEP.SCR'), gxb)
print('   release/%s(GX4000).cpr' % NAME)
print('termine')
