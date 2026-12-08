import json
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.collections import PatchCollection
from matplotlib.patches import Rectangle

data = json.load(open("/home/punee/OpenLaneUser/designs/alu_gds/layout_rects.json"))
style = [("met1", "#3a6fd8", 0.45), ("met2", "#e8782a", 0.45), ("met3", "#2e9e4f", 0.55)]
OUT = "/mnt/d/alu-rtl-to-gdsii/docs/images/"

def draw(box, name, title):
    fig, ax = plt.subplots(figsize=(9, 8))
    for layer, color, alpha in style:
        patches = []
        for x0, y0, x1, y1 in data[layer]:
            if box and (x1 < box[0] or x0 > box[2] or y1 < box[1] or y0 > box[3]):
                continue
            patches.append(Rectangle((x0, y0), x1 - x0, y1 - y0))
        ax.add_collection(PatchCollection(patches, facecolor=color, edgecolor="none",
                                          alpha=alpha, label="%s (%d shapes)" % (layer, len(patches))))
    if box:
        ax.set_xlim(box[0], box[2]); ax.set_ylim(box[1], box[3])
    else:
        ax.set_xlim(0, 181.5); ax.set_ylim(0, 192.2)
    ax.set_aspect("equal")
    ax.set_xlabel("x (um)"); ax.set_ylabel("y (um)")
    ax.set_title(title)
    ax.legend(loc="upper right", fontsize=8)
    fig.savefig(OUT + name, dpi=150, bbox_inches="tight")
    plt.close(fig)
    print("SAVED", name)

draw(None, "layout_full.png", "alu_top, Sky130, 10 ns run: met1, met2, met3 (181.5 x 192.2 um)")
draw((60, 70, 120, 120), "layout_zoom.png", "Zoom: 60 x 50 um window")
