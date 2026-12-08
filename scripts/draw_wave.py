import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

VCD = "/home/punee/OpenLaneUser/designs/alu_gds/src/tb_alu_top.vcd"
OUT = "/mnt/d/alu-rtl-to-gdsii/docs/images/waveform_rtl.png"
want = ["clk", "a", "b", "op", "result"]
ids = {}
scope = []
vals = {n: [] for n in want}
t = 0
for line in open(VCD):
    w = line.split()
    if not w:
        continue
    if w[0] == "$scope":
        scope.append(w[2])
    elif w[0] == "$upscope":
        scope.pop()
    elif w[0] == "$var" and scope == ["tb_alu_top"] and w[4] in want:
        ids[w[3]] = w[4]
    elif w[0][0] == "#":
        t = int(w[0][1:])
    elif w[0][0] == "b" and len(w) == 2 and w[1] in ids:
        vals[ids[w[1]]].append((t, w[0][1:]))
    elif w[0][0] in "01" and len(w[0]) > 1 and w[0][1:] in ids:
        vals[ids[w[0][1:]]].append((t, w[0][0]))

def hexv(s):
    return "x" if "x" in s else "%x" % int(s, 2)

fig, axs = plt.subplots(len(want), 1, figsize=(12, 7), sharex=True)
for ax, n in zip(axs, want):
    pts = vals[n]
    ax.set_ylabel(n, rotation=0, labelpad=25)
    ax.set_yticks([])
    if n == "clk":
        xs = [p[0] for p in pts] + [355]
        ys = [int(p[1]) for p in pts] + [int(pts[-1][1])]
        ax.step(xs, ys, where="post")
    else:
        for i, (tt, v) in enumerate(pts):
            end = pts[i + 1][0] if i + 1 < len(pts) else 355
            ax.axvspan(tt, end, ymin=0.1, ymax=0.9, fill=False, edgecolor="black")
            ax.text((tt + end) / 2, 0.5, hexv(v), ha="center", va="center", fontsize=7,
                    transform=ax.get_xaxis_transform())
axs[-1].set_xlabel("time (ns)")
axs[0].set_title("alu_top RTL simulation: add, sub, sra, sll, slt, sltu, xor, srl, or, and, default")
fig.savefig(OUT, dpi=150, bbox_inches="tight")
print("WAVE_SAVED")
