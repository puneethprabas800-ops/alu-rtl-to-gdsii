#!/usr/bin/env python3
# cmp_vcd.py RTL.vcd GATE.vcd : print result at the end of each test case
import sys

def load(path, name, scale):
    ids = {}
    scope = []
    vals = {}
    t = 0
    for line in open(path):
        w = line.split()
        if not w:
            continue
        if w[0] == "$scope":
            scope.append(w[2])
        elif w[0] == "$upscope":
            scope.pop()
        elif w[0] == "$var" and w[4] == name and scope == ["tb_alu_top"]:
            ids[w[3]] = name
        elif w[0][0] == "#":
            t = int(w[0][1:]) // scale
        elif w[0][0] == "b" and len(w) == 2 and w[1] in ids:
            vals[t] = w[0][1:]
    return vals

def at(vals, t):
    best = None
    for k in sorted(vals):
        if k <= t:
            best = vals[k]
    return best

rtl = load(sys.argv[1], "result", 1)
gate = load(sys.argv[2], "result", 1000000000000)
for t in (55, 85, 115, 145, 175, 205, 235, 265, 295, 325, 355):
    r = at(rtl, t)
    g = at(gate, t)
    print("t=%3d rtl=%s gate=%s %s" % (t, r, g, "MATCH" if r == g else "DIFF"))
