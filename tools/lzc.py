#!/usr/bin/env python3
"""Compression LZ simple pour le chargeur  decodage tres court en Z80
0xxxxxxx                 x+1 octets litteraux suivent
10xxxxxx o               copie de x+2 octets  distance o+1  1 a 256
11xxxxxx o o             copie de x+3 octets  distance 1 a 65536  octet bas d abord  x de 0 a 62
11111111                 fin
analyse optimale par programmation dynamique"""
import sys

def compress(d):
    n = len(d)
    INF = 1 << 30
    cost = [INF] * (n + 1); cost[n] = 0
    choice = [None] * (n + 1)
    # positions precedentes pour chaque paire d octets
    idx = {}
    cands = [[] for _ in range(n)]
    for i in range(n - 1):
        k = d[i] | d[i + 1] << 8
        lst = idx.setdefault(k, [])
        cands[i] = lst[-400:][::-1]
        lst.append(i)
    for i in range(n - 1, -1, -1):
        best = INF; bc = None
        for L in range(1, min(128, n - i) + 1):        # litteraux
            c = 1 + L + cost[i + L]
            if c < best: best, bc = c, ('L', L)
        for j in cands[i] if i < n - 1 else []:
            dist = i - j
            m = 0
            while i + m < n and d[j + m] == d[i + m] and m < 66: m += 1
            if dist <= 256:
                for L in range(2, min(m, 65) + 1):
                    c = 2 + cost[i + L]
                    if c < best: best, bc = c, ('S', L, dist)
            for L in range(3, min(m, 65) + 1):
                c = 3 + cost[i + L]
                if c < best: best, bc = c, ('F', L, dist)
        cost[i] = best; choice[i] = bc
    out = bytearray(); i = 0
    while i < n:
        c = choice[i]
        if c[0] == 'L':
            out.append(c[1] - 1); out += d[i:i + c[1]]; i += c[1]
        elif c[0] == 'S':
            out.append(0x80 | (c[1] - 2)); out.append(c[2] - 1); i += c[1]
        else:
            out.append(0xC0 | (c[1] - 3)); o = c[2] - 1
            out.append(o & 0xFF); out.append(o >> 8); i += c[1]
    out.append(0xFF)
    return bytes(out)

def decompress(z):
    out = bytearray(); i = 0
    while True:
        c = z[i]; i += 1
        if c == 0xFF: return bytes(out)
        if c < 0x80:
            out += z[i:i + c + 1]; i += c + 1
        elif c < 0xC0:
            L = (c & 0x3F) + 2; dist = z[i] + 1; i += 1
            for _ in range(L): out.append(out[-dist])
        else:
            L = (c & 0x3F) + 3; dist = (z[i] | z[i + 1] << 8) + 1; i += 2
            for _ in range(L): out.append(out[-dist])

if __name__ == '__main__':
    d = open(sys.argv[1], 'rb').read()
    z = compress(d)
    assert decompress(z) == d
    open(sys.argv[2], 'wb').write(z)
    print(len(d), '->', len(z))
