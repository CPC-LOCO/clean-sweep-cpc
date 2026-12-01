#!/usr/bin/env python3
"""Fichier cassette CPC au format CDT  TZX  blocs 11 a la vitesse voulue
mkcdt.py sortie.cdt baud NOM:fichier:charge:exec [...]
chaque fichier est coupe en blocs de 2 Ko  un enregistrement d en-tete puis un de donnees
chaque enregistrement  amorce de bits 1  bit 0 de synchro  octet de synchro
segments de 256 octets suivis de leur CRC  4 octets FF de fin"""
import sys, struct

def crc16(data):
    c = 0xFFFF
    for b in data:
        c ^= b << 8
        for _ in range(8):
            c = ((c << 1) ^ 0x1021) & 0xFFFF if c & 0x8000 else (c << 1) & 0xFFFF
    return c ^ 0xFFFF

def record(sync, data):
    out = bytearray([sync])
    for i in range(0, len(data), 256):
        seg = bytes(data[i:i + 256]).ljust(256, b'\0')
        c = crc16(seg)
        out += seg + bytes([c >> 8, c & 0xFF])
    out += b'\xFF\xFF\xFF\xFF'
    return out

def block11(data, baud, pause):
    zero = round(3500000 / (baud * 3))      # demi periode d un bit 0  en cycles a 3 5 MHz
    one = zero * 2
    return bytes([0x11]) + struct.pack('<HHHHHHBH', one, zero, zero, zero, one, 4096, 8, pause) \
        + struct.pack('<I', len(data))[:3] + data

def tape_file(name, data, load, exe, ftype, baud):
    out = bytearray()
    n = len(data); nb = (n + 2047) // 2048
    for k in range(nb):
        chunk = data[k * 2048:(k + 1) * 2048]
        h = bytearray(64)
        h[0:16] = name.encode().ljust(16, b'\0')[:16]
        h[16] = k + 1
        h[17] = 0xFF if k == nb - 1 else 0
        h[18] = ftype
        h[19:21] = struct.pack('<H', len(chunk))
        h[21:23] = struct.pack('<H', load + k * 2048)
        h[23] = 0xFF if k == 0 else 0
        h[24:26] = struct.pack('<H', n)
        h[26:28] = struct.pack('<H', exe)
        out += block11(record(0x2C, h), baud, 20)
        out += block11(record(0x16, chunk), baud, 3000)   # le CPC coupe le moteur entre deux blocs puis attend 2 s
    return out

if __name__ == '__main__':
    baud = int(sys.argv[2])
    tzx = bytearray(b'ZXTape!\x1a\x01\x14')
    tzx += bytes([0x20]) + struct.pack('<H', 1000)        # silence d une seconde au debut
    for spec in sys.argv[3:]:
        name, path, load, exe = spec.split(':')
        data = open(path, 'rb').read()
        tzx += tape_file(name, data, int(load, 16), int(exe, 16), 2, baud)
        print(name, len(data), 'octets', (len(data) + 2047) // 2048, 'blocs')
    open(sys.argv[1], 'wb').write(tzx)
    print('ok', sys.argv[1], len(tzx), 'octets')
