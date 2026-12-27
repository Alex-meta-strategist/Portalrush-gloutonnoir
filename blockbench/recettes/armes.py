"""Ce qu'on ramène du trou : trois armes trouvées sur les coincés, et le tube de lubrifiant.

    PYTHONPATH=<skill>/scripts python armes.py ../armes
"""
import sys
from pathlib import Path

import dessiner_armes as D
import numpy as np
from dessiner_armes import Arme, bandes, motif
from PIL import Image

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "armes")
SORTIE.mkdir(parents=True, exist_ok=True)
D.MATIERES.update({k: D.T(*v) for k, v in {
    "gel": ((24, 150, 172), (38, 184, 200), (62, 214, 220), (104, 236, 234), (170, 252, 246)), "bave": ((70, 200, 206), (110, 226, 226), (160, 244, 240), (214, 254, 250)),
    "rouille": ((66, 44, 36), (94, 60, 44), (124, 76, 50), (112, 98, 90), (146, 136, 128)), "caoutchouc": ((120, 24, 26), (154, 32, 32), (186, 44, 40), (214, 66, 56), (236, 104, 88)),
    "metal": ((158, 168, 172), (188, 198, 200), (214, 222, 222), (236, 242, 242), (252, 254, 254)), "etiquette": ((206, 160, 30), (232, 190, 44), (250, 214, 76), (255, 236, 140)), "encre": ((8, 74, 92), (14, 100, 118), (24, 128, 144), (40, 160, 172)),
    "os_use": ((150, 152, 132), (180, 182, 160), (206, 208, 186), (230, 232, 214))}.items()})
OPACITE = {"gel": 165, "bave": 190}


class ArmeGel(Arme):
    """Une arme dont les morceaux en slime laissent voir à travers."""

    def _texture(s):
        super()._texture()
        im = np.array(s.tex)
        for (i, _), (x, y, w, h) in s.pos.items():
            a = OPACITE.get(s.cubes[i]["mat"])
            if a:
                z = im[y:y + h, x:x + w]
                z[..., 3] = a
                if min(w, h) > 2:
                    z[0, :, 3] = z[-1, :, 3] = z[:, 0, 3] = z[:, -1, 3] = min(255, a + 60)
        s.tex = Image.fromarray(im)


gel = dict(lumiere=6)
# ---- Épée Rongée : ce qui reste d'une très bonne épée. Le slime bouche les trous et il a encore faim
A = ArmeGel("epee_rongee", graine=4)
A.groupe("poignee")
A.centre("pommeau", 8, -5.6, -3.4, 3, 3, "rouille")
A.centre("poignee", 8, -3.4, 4, 2, 2, "cuir")
A.groupe("garde")
A.cube("garde", (3.4, 4, 6.6), (12.6, 6, 9.4), "rouille", sens="x")
A.segment("quillon", (3.8, 5), 67.5, 3, 1.8, 1.8, "rouille")
A.groupe("lame")
A.centre("lame_1", 8, 6, 11, 4, 1.4, "acier", motif=[motif(["1.0.", ".00.", "0..1"], "rouille")])
A.cube("lame_2", (7.4, 11, 7.3), (10, 15, 8.7), "acier", motif=[motif(["0..", ".1.", "00."], "rouille")])
A.centre("lame_3", 8.2, 15, 20, 3.6, 1.4, "acier", motif=[motif([".0..", "00..", "...1"], "rouille")])
A.cube("lame_4", (6.4, 20, 7.3), (8.6, 23.4, 8.7), "acier")
A.segment("pointe", (7.4, 23), 22.5, 3.6, 1.7, 1.3, "fil")
A.groupe("slime")
A.cube("bouche_trou_1", (5.6, 10.4, 6.8), (8.2, 15.6, 9.2), "gel", **gel)
A.cube("bouche_trou_2", (8, 19.6, 6.9), (10.4, 23.8, 9.1), "gel", **gel)
A.cube("bouche_trou_3", (6.6, 6.4, 6.7), (11, 9.4, 9.3), "gel", **gel)
A.cube("goutte", (10.2, 16.4, 7.4), (11.4, 19.8, 8.6), "bave", **gel)
A.enregistrer(SORTIE / "epee_rongee.bbmodel", poignee=.25, echelle=.54, angle=-14)

# ---- Grande Ventouse : la première idée qu'ils ont eue pour déboucher le Goulot
A = ArmeGel("grande_ventouse", graine=9)
A.groupe("manche")
A.centre("bout", 8, -11, -9, 2.6, 2.6, "rouille")
A.centre("manche_bas", 8, -9, -2, 2, 2, "bois")
A.centre("prise", 8, -3, 4, 2.5, 2.5, "cuir")
A.centre("manche_haut", 8, 4, 16, 2, 2, "bois")
A.groupe("ventouse")
A.centre("collier", 8, 14.6, 17, 3.6, 3.6, "rouille")
A.centre("cloche_1", 8, 17, 19, 6, 6, "caoutchouc")
A.centre("cloche_2", 8, 19, 22, 9, 9, "caoutchouc")
A.centre("cloche_3", 8, 22, 25, 11.4, 11.4, "caoutchouc")
A.centre("levre", 8, 24.8, 26.2, 12.8, 12.8, "caoutchouc")
A.groupe("slime")
A.centre("creux", 8, 26, 27.2, 9.6, 9.6, "gel", **gel)
A.cube("coulure_1", (12.6, 19.6, 6), (14.6, 25.4, 8.4), "gel", **gel)
A.cube("coulure_2", (3.4, 21, 8.6), (5, 25.6, 10.8), "gel", **gel)
A.cube("fil", (12.9, 16.6, 6.6), (13.9, 19.6, 7.6), "bave", **gel)
A.enregistrer(SORTIE / "grande_ventouse.bbmodel", poignee=.5, echelle=.5, angle=-12)

# ---- Canne à Colle : un œil de Crachecolle au bout d'un os, encore en état de marche
A = ArmeGel("canne_a_colle", graine=12)
A.groupe("canne")
A.centre("bout", 8, -10, -7.6, 3, 3, "os_use")
A.centre("canne", 8, -7.6, 14, 1.8, 1.8, "os_use")
A.centre("prise", 8, -2.6, 3.6, 2.4, 2.4, "cuir")
A.centre("noeud", 8, 13.4, 16, 3.2, 3.2, "os_use")
A.groupe("tete")
A.segment("griffe_a", (6.2, 15), 45, 4.4, 1.4, 1.4, "os_use")
A.segment("griffe_b", (9.8, 15), -45, 4.4, 1.4, 1.4, "os_use")
A.segment("griffe_c", (3.4, 17.8), 0, 4.6, 1.3, 1.3, "os_use")
A.segment("griffe_d", (12.6, 17.8), 0, 4.6, 1.3, 1.3, "os_use")
A.centre("oeil", 8, 17.4, 22.4, 5, 5, "metal", motif=[motif([".....", ".000.", ".010.", ".000."], "encre", ("north", "south", "east", "west"))])
A.centre("goutte", 8, 16.4, 23.6, 7.4, 7.4, "gel", **gel)
A.centre("pointe_goutte", 8, 23.5, 25.4, 3.4, 3.4, "gel", **gel)
A.enregistrer(SORTIE / "canne_a_colle.bbmodel", poignee=.5, echelle=.52, angle=-12)

# ---- Tube de Lubrifiant : bouchon rouge, étiquette jaune, une goutte dessus. Il n'en manque pas une goutte
A = ArmeGel("tube_lubrifiant", graine=2)
A.groupe("bouchon")
A.centre("bouchon", 8, 0, 3.4, 5, 5, "caoutchouc", motif=[motif(["4.4.4"] * 4, "caoutchouc", ("north", "south", "east", "west"))])
A.centre("col", 8, 3.3, 4.6, 3, 3, "metal")
A.groupe("tube")
A.centre("epaule", 8, 4.5, 5.6, 7.4, 5, "metal")
A.centre("corps", 8, 5.5, 16, 8, 5.4, "metal", motif=[motif(["........", "22222222", "2221.222", "221..122", "21....12", "21....12", "221..122", "22222222", "33333333"], "etiquette", ("north", "south")), motif(["........", "........", "....0...", "...00...", "..0110..", "..0111..", "...00..."], "encre", ("north", "south")),
                                                             motif([".....", "22222", "22222", "22222", "22222", "22222", "22222", "22222", "33333"], "etiquette", ("east", "west"))])
A.centre("retreci", 8, 15.9, 18, 8.6, 3.4, "metal")
A.centre("pli", 8, 17.9, 20, 9.2, 1.4, "metal", motif=[bandes([1], "metal", 10, 0)])
A.groupe("goutte")
A.cube("goutte", (11.2, .6, 6.2), (13, 2.8, 8), "bave", lumiere=10)
A.enregistrer(SORTIE / "tube_lubrifiant.bbmodel", poignee=6, echelle=.4, angle=-6, echelle_3e=.6)
