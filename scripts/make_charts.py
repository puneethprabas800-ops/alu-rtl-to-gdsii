import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

OUT = "/mnt/d/alu-rtl-to-gdsii/docs/images/"

# 1. clock sweep, original ALU, signoff worst slack, typical corner
per = [10, 6, 5.5, 5.0]
slk = [4.76, 0.87, 0.30, -0.17]
fig, ax = plt.subplots(figsize=(7, 4.5))
ax.plot(per, slk, "o-")
ax.axhline(0, color="red", lw=1)
for p, s in zip(per, slk):
    ax.annotate("%.2f" % s, (p, s), textcoords="offset points", xytext=(5, 6))
ax.set_xlabel("clock period (ns)")
ax.set_ylabel("worst setup slack (ns)")
ax.set_title("Original ALU: slack vs clock period (typical corner)")
ax.invert_xaxis()
fig.savefig(OUT + "clock_sweep.png", dpi=150, bbox_inches="tight")
plt.close(fig)

# 2. area by part, standalone Yosys (um2)
names = ["adder", "3 shifters\n(together)", "slt+sltu", "flip-flops\n(100)"]
vals = [965.9, 3375.7, 609.3, 2001.9]
fig, ax = plt.subplots(figsize=(7, 4.5))
ax.bar(names, vals, color=["#3a6fd8", "#e8782a", "#2e9e4f", "#888888"])
for i, v in enumerate(vals):
    ax.text(i, v + 40, "%.0f" % v, ha="center")
ax.set_ylabel("area (um2)")
ax.set_title("Area by part (standalone Yosys runs)")
fig.savefig(OUT + "area_breakdown.png", dpi=150, bbox_inches="tight")
plt.close(fig)

# 3. original vs shared at 6.5 ns
fig, axs = plt.subplots(1, 2, figsize=(9, 4.2))
axs[0].bar(["original", "shared"], [12235, 9126], color=["#3a6fd8", "#2e9e4f"])
axs[0].set_title("Design area (um2)")
for i, v in enumerate([12235, 9126]):
    axs[0].text(i, v + 150, str(v), ha="center")
axs[1].bar(["original", "shared"], [1.37, 0.58], color=["#3a6fd8", "#2e9e4f"])
axs[1].set_title("Worst slack at 6.5 ns (ns)")
for i, v in enumerate([1.37, 0.58]):
    axs[1].text(i, v + 0.03, str(v), ha="center")
fig.savefig(OUT + "original_vs_shared.png", dpi=150, bbox_inches="tight")
plt.close(fig)
print("CHARTS_DONE")
