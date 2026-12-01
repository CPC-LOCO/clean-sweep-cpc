#!/usr/bin/env python3
"""Cree une image .dsk CPC (format DATA, 40 pistes, 9 secteurs C1-C9)
et y range des fichiers binaires avec en-tete AMSDOS.
Usage : mkdsk.py sortie.dsk NOM.BIN:fichier:charge:exec [...]"""
import sys

TRACKS, SECT, SSIZE = 40, 9, 512

def amsdos_header(name, data, load, exe, ftype=2):
    base, _, ext = name.upper().partition('.')
    h = bytearray(128)
    h[1:9] = base.ljust(8)[:8].encode()
    h[9:12] = ext.ljust(3)[:3].encode()
    h[18] = ftype
    n = len(data)
    h[21:23] = load.to_bytes(2, 'little')
    h[24:26] = n.to_bytes(2, 'little')
    h[26:28] = exe.to_bytes(2, 'little')
    h[64:67] = n.to_bytes(3, 'little')
    h[67:69] = (sum(h[0:67]) & 0xFFFF).to_bytes(2, 'little')
    return bytes(h)

def build(files):
    disk = bytearray([0xE5]) * (TRACKS * SECT * SSIZE)   # logique, piste par piste
    dirent = bytearray([0xE5]) * 2048
    nextblock = 2; ent = 0
    for name, data in files:
        nblocks = (len(data) + 1023) // 1024
        blocks = list(range(nextblock, nextblock + nblocks))
        nextblock += nblocks
        for i, b in enumerate(blocks):
            chunk = data[i*1024:(i+1)*1024]
            disk[b*1024:b*1024+len(chunk)] = chunk
        base, _, ext = name.upper().partition('.')
        records = (len(data) + 127) // 128
        ext_no = 0
        while True:
            e = bytearray(32)
            e[0] = 0
            e[1:9] = base.ljust(8)[:8].encode()
            e[9:12] = ext.ljust(3)[:3].encode()
            e[12] = ext_no
            rc = min(128, records - ext_no * 128)
            e[15] = rc
            bl = blocks[ext_no*16:(ext_no+1)*16]
            for i, b in enumerate(bl): e[16+i] = b
            dirent[ent*32:(ent+1)*32] = e; ent += 1
            ext_no += 1
            if ext_no * 128 >= records: break
    disk[0:2048] = dirent
    out = bytearray(256)
    out[0:34] = b'MV - CPCEMU Disk-File\r\nDisk-Info\r\n'
    out[34:48] = b'CleanSweepCPC'.ljust(14)[:14]
    out[48] = TRACKS; out[49] = 1
    tsize = 256 + SECT * SSIZE
    out[50:52] = tsize.to_bytes(2, 'little')
    for t in range(TRACKS):
        ti = bytearray(256)
        ti[0:12] = b'Track-Info\r\n'
        ti[16] = t; ti[17] = 0
        ti[20] = 2; ti[21] = SECT; ti[22] = 0x4E; ti[23] = 0xE5
        # entrelacement standard C1 C6 C2 C7 C3 C8 C4 C9 C5
        order = [0xC1,0xC6,0xC2,0xC7,0xC3,0xC8,0xC4,0xC9,0xC5]
        body = bytearray()
        for i, sid in enumerate(order):
            p = 24 + i*8
            ti[p] = t; ti[p+1] = 0; ti[p+2] = sid; ti[p+3] = 2
            ls = t*SECT + (sid - 0xC1)
            body += disk[ls*SSIZE:(ls+1)*SSIZE]
        out += ti + body
    return bytes(out)

if __name__ == '__main__':
    files = []
    for spec in sys.argv[2:]:
        name, path, load, exe = spec.split(':')
        data = open(path, 'rb').read()
        load = int(load, 16); exe = int(exe, 16)
        files.append((name, amsdos_header(name, data, load, exe) + data))
    open(sys.argv[1], 'wb').write(build(files))
    print('ok', sys.argv[1])
