#!/usr/bin/env python3
"""Cartouche GX4000 et CPC Plus au format CPR
mkcpr.py sortie.cpr page0.bin page1.bin ...
chaque fichier est coupe et complete en pages de 16 Ko  dans l ordre
format RIFF  AMS!  puis un bloc cbNN de 16384 octets par page"""
import sys, struct
pages = []
for f in sys.argv[2:]:
    d = open(f, 'rb').read()
    for i in range(0, max(len(d), 1), 16384):
        pages.append(d[i:i + 16384].ljust(16384, b'\0'))
body = b'AMS!'
for n, p in enumerate(pages):
    body += b'cb%02d' % n + struct.pack('<I', 16384) + p
open(sys.argv[1], 'wb').write(b'RIFF' + struct.pack('<I', len(body)) + body)
print('ok', len(pages), 'pages', 8 + len(body), 'octets')
