#!/usr/bin/env python3
"""Mini assembleur Z80, syntaxe compatible WinAPE (sous-ensemble).
Usage : z80asm.py source.asm sortie.bin  -> affiche org, taille, symboles"""
import re, sys

R8 = {'B':0,'C':1,'D':2,'E':3,'H':4,'L':5,'(HL)':6,'A':7}
RP = {'BC':0,'DE':1,'HL':2,'SP':3}
RP2 = {'BC':0,'DE':1,'HL':2,'AF':3}
CC = {'NZ':0,'Z':1,'NC':2,'C':3,'PO':4,'PE':5,'P':6,'M':7}
ALU = {'ADD':0,'ADC':1,'SUB':2,'SBC':3,'AND':4,'XOR':5,'OR':6,'CP':7}
ROT = {'RLC':0,'RRC':1,'RL':2,'RR':3,'SLA':4,'SRA':5,'SRL':7}
SIMPLE = {'NOP':[0],'HALT':[0x76],'DI':[0xF3],'EI':[0xFB],'EXX':[0xD9],'RLA':[0x17],'RRA':[0x1F],
          'RLCA':[0x07],'RRCA':[0x0F],'CPL':[0x2F],'SCF':[0x37],'CCF':[0x3F],'DAA':[0x27],
          'NEG':[0xED,0x44],'LDIR':[0xED,0xB0],'LDDR':[0xED,0xB8],'LDI':[0xED,0xA0],'LDD':[0xED,0xA8],
          'OUTI':[0xED,0xA3],'RETI':[0xED,0x4D],'RETN':[0xED,0x45]}

class AsmError(Exception): pass

class Asm:
    def __init__(self):
        self.sym = {}
        self.pc = 0
        self.org = None
        self.mem = {}
        self.final = False

    def num(self, s):
        s = s.strip()
        t = s
        t = re.sub(r'&([0-9A-Fa-f]+)', r'0x\1', t)
        t = re.sub(r'#([0-9A-Fa-f]+)', r'0x\1', t)
        t = re.sub(r'\$([0-9A-Fa-f]+)', r'0x\1', t)
        t = re.sub(r'%([01]+)', r'0b\1', t)
        t = re.sub(r"'(.)'", lambda m: str(ord(m.group(1))), t)
        t = re.sub(r'\bAND\b', '&', t, flags=re.I)
        t = re.sub(r'\bOR\b', '|', t, flags=re.I)
        t = re.sub(r'\bMOD\b', '%', t, flags=re.I)
        t = t.replace('/', '//')
        def rep(m):
            n = m.group(0)
            if n.lower().startswith('0x') or n.lower().startswith('0b'):
                return n
            k = n.upper()
            if k in self.sym: return str(self.sym[k])
            if self.final: raise AsmError('symbole inconnu ' + n)
            return '0'
        t = re.sub(r'\b0[xXbB][0-9A-Fa-f]+\b|\b[A-Za-z_][A-Za-z0-9_]*\b', rep, t)
        try:
            return int(eval(t, {'__builtins__': {}}, {}))
        except Exception as e:
            raise AsmError('expression ' + s)

    def emit(self, bs):
        for b in bs:
            self.mem[self.pc] = b & 0xFF
            self.pc += 1

    def w(self, v):
        return [v & 0xFF, (v >> 8) & 0xFF]

    def ind(self, s):
        s = s.strip()
        return s.startswith('(') and s.endswith(')')

    def ins(self, mn, ops):
        U = [o.strip().upper().replace(' ', '') for o in ops]
        e = self.emit
        if mn in SIMPLE and not ops: return e(SIMPLE[mn])
        if mn == 'IM': return e([0xED, {0:0x46,1:0x56,2:0x5E}[self.num(ops[0])]])
        if mn == 'RST': return e([0xC7 + self.num(ops[0])])
        if mn == 'EX':
            if U == ['DE','HL']: return e([0xEB])
            if U == ["AF","AF'"]: return e([0x08])
            if U == ['(SP)','HL']: return e([0xE3])
        if mn in ('PUSH','POP'):
            return e([(0xC5 if mn == 'PUSH' else 0xC1) | (RP2[U[0]] << 4)])
        if mn == 'RET':
            if not ops: return e([0xC9])
            return e([0xC0 | (CC[U[0]] << 3)])
        if mn in ('JP','CALL'):
            if mn == 'JP' and U[0] == '(HL)': return e([0xE9])
            if len(ops) == 2:
                return e([(0xC2 if mn == 'JP' else 0xC4) | (CC[U[0]] << 3)] + self.w(self.num(ops[1])))
            return e([0xC3 if mn == 'JP' else 0xCD] + self.w(self.num(ops[0])))
        if mn in ('JR','DJNZ'):
            if len(ops) == 2:
                op = {'NZ':0x20,'Z':0x28,'NC':0x30,'C':0x38}[U[0]]; t = ops[1]
            else:
                op = 0x18 if mn == 'JR' else 0x10; t = ops[0]
            d = self.num(t) - (self.pc + 2)
            if self.final and not -128 <= d <= 127: raise AsmError('saut relatif trop loin')
            return e([op, d & 0xFF])
        if mn in ('INC','DEC'):
            if U[0] in RP: return e([(0x03 if mn == 'INC' else 0x0B) | (RP[U[0]] << 4)])
            return e([(0x04 if mn == 'INC' else 0x05) | (R8[U[0]] << 3)])
        if mn in ALU:
            if len(ops) == 2 and U[0] == 'HL':
                if mn == 'ADD': return e([0x09 | (RP[U[1]] << 4)])
                if mn == 'SBC': return e([0xED, 0x42 | (RP[U[1]] << 4)])
                if mn == 'ADC': return e([0xED, 0x4A | (RP[U[1]] << 4)])
            src = ops[-1]; su = U[-1]
            if su in R8: return e([0x80 | (ALU[mn] << 3) | R8[su]])
            return e([0xC6 | (ALU[mn] << 3), self.num(src)])
        if mn in ROT:
            return e([0xCB, (ROT[mn] << 3) | R8[U[0]]])
        if mn in ('BIT','SET','RES'):
            base = {'BIT':0x40,'RES':0x80,'SET':0xC0}[mn]
            return e([0xCB, base | (self.num(ops[0]) << 3) | R8[U[1]]])
        if mn == 'OUT':
            if U[0] == '(C)': return e([0xED, 0x41 | (R8[U[1]] << 3)])
            return e([0xD3, self.num(ops[0][1:-1])])
        if mn == 'IN':
            if U[1] == '(C)': return e([0xED, 0x40 | (R8[U[0]] << 3)])
            return e([0xDB, self.num(ops[1].strip()[1:-1])])
        if mn == 'LD':
            d, s = U
            if d in R8 and s in R8: return e([0x40 | (R8[d] << 3) | R8[s]])
            if d == 'A' and s == '(BC)': return e([0x0A])
            if d == 'A' and s == '(DE)': return e([0x1A])
            if d == '(BC)' and s == 'A': return e([0x02])
            if d == '(DE)' and s == 'A': return e([0x12])
            if d == 'SP' and s == 'HL': return e([0xF9])
            if d == 'A' and self.ind(s): return e([0x3A] + self.w(self.num(ops[1].strip()[1:-1])))
            if s == 'A' and self.ind(d): return e([0x32] + self.w(self.num(ops[0].strip()[1:-1])))
            if d in R8: return e([0x06 | (R8[d] << 3), self.num(ops[1])])
            if d in RP:
                if self.ind(s):
                    a = self.num(ops[1].strip()[1:-1])
                    if d == 'HL': return e([0x2A] + self.w(a))
                    return e([0xED, 0x4B | (RP[d] << 4)] + self.w(a))
                return e([0x01 | (RP[d] << 4)] + self.w(self.num(ops[1])))
            if self.ind(d) and s in RP:
                a = self.num(ops[0].strip()[1:-1])
                if s == 'HL': return e([0x22] + self.w(a))
                return e([0xED, 0x43 | (RP[s] << 4)] + self.w(a))
        raise AsmError('instruction non geree %s %s' % (mn, ','.join(ops)))

    def split_ops(self, s):
        out = []; cur = ''; q = False
        for ch in s:
            if ch == '"': q = not q
            if ch == ',' and not q:
                out.append(cur); cur = ''
            else:
                cur += ch
        if cur.strip(): out.append(cur)
        return [o.strip() for o in out]

    def pass_(self, lines):
        self.pc = 0; self.mem = {}; self.org = None
        seen = set()
        for no, raw in enumerate(lines, 1):
            line = raw.rstrip('\n')
            # retire commentaire hors chaine
            q = False; cut = len(line)
            for i, ch in enumerate(line):
                if ch == '"': q = not q
                if ch == ';' and not q: cut = i; break
            line = line[:cut].rstrip()
            if not line.strip(): continue
            try:
                label = None
                if not line[0].isspace():
                    m = re.match(r'([A-Za-z_][A-Za-z0-9_]*):?\s*(.*)', line)
                    label, line = m.group(1).upper(), m.group(2)
                else:
                    line = line.strip()
                parts = line.split(None, 1)
                mn = parts[0].upper() if parts else ''
                rest = parts[1] if len(parts) > 1 else ''
                if label:
                    if label in seen: raise AsmError('label en double ' + label)
                    seen.add(label)
                if mn == 'EQU':
                    self.sym[label] = self.num(rest); continue
                if label: self.sym[label] = self.pc
                if not mn: continue
                if mn == 'ORG':
                    self.pc = self.num(rest)
                    if self.org is None: self.org = self.pc
                    continue
                if mn in ('NOLIST','LIST','RUN','WRITE','SAVE'):
                    continue
                if mn in ('DEFB','DB','DEFM'):
                    for o in self.split_ops(rest):
                        if o.startswith('"'): self.emit([ord(c) for c in o[1:-1]])
                        else: self.emit([self.num(o)])
                    continue
                if mn in ('DEFW','DW'):
                    for o in self.split_ops(rest): self.emit(self.w(self.num(o)))
                    continue
                if mn in ('DEFS','DS'):
                    o = self.split_ops(rest)
                    self.emit([self.num(o[1]) if len(o) > 1 else 0] * self.num(o[0]))
                    continue
                self.ins(mn, self.split_ops(rest))
            except AsmError as ex:
                if self.final or 'double' in str(ex): raise AsmError('ligne %d : %s\n  %s' % (no, ex, raw.strip()))
            except Exception as ex:
                raise AsmError('ligne %d : %r\n  %s' % (no, ex, raw.strip()))

    def assemble(self, text):
        lines = text.split('\n')
        self.final = False; self.pass_(lines); self.pass_(lines)
        self.final = True; self.pass_(lines)
        lo = min(self.mem); hi = max(self.mem)
        return lo, bytes(self.mem.get(a, 0) for a in range(lo, hi + 1))

if __name__ == '__main__':
    a = Asm()
    lo, data = a.assemble(open(sys.argv[1], encoding='ascii').read())
    open(sys.argv[2], 'wb').write(data)
    print('org &%04X  taille %d octets  fin &%04X' % (lo, len(data), lo + len(data) - 1))
    for k in sorted(a.sym, key=lambda k: a.sym[k]):
        print('  %-14s &%04X' % (k, a.sym[k]))
