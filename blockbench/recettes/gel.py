"""Ce que tous les slimes de l'île ont en commun : un gel turquoise à travers lequel on voit, et les affaires de ceux qu'ils ont avalés.

Lance une recette avec les scripts du skill portalrush-ile dans PYTHONPATH :
    PYTHONPATH=<skill>/scripts python collegoutte.py ../monstres
"""
import math
import sys
from pathlib import Path

import numpy as np
from dessiner_monstres import Monstre, dessin, matrice, tourner, SIGNES  # noqa: F401

SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "monstres")
OPACITE = {"gel": 140, "gel_clair": 125, "gel_dense": 185, "bave": 170}
vague = lambda u, d=0: math.sin(2 * math.pi * (u + d))


class Slime(Monstre):
    """Un Monstre qui sait s'écraser (échelle différente en largeur et en hauteur) et dont la peau laisse voir le dedans."""

    def __init__(s, id, graine=1):
        super().__init__(id, graine)
        gel = [(24, 150, 172), (38, 184, 200), (62, 214, 220), (104, 236, 234), (170, 252, 246)]
        s.matiere("gel", gel)
        s.matiere("gel_clair", [(60, 190, 200), (92, 214, 218), (128, 234, 232), (176, 248, 244), (226, 255, 252)])
        s.matiere("gel_dense", [(12, 104, 120), (18, 128, 142), (28, 152, 164), (44, 178, 186), (84, 212, 212)])
        s.matiere("bave", [(70, 200, 206), (110, 226, 226), (160, 244, 240), (214, 254, 250)])
        s.matiere("noyau", [(8, 74, 92), (12, 92, 110), (18, 112, 128), (28, 134, 148)], "peau")
        s.matiere("creux", [(6, 22, 34), (9, 32, 46), (14, 44, 60)])
        s.matiere("rouille", [(66, 44, 36), (94, 60, 44), (124, 76, 50), (112, 98, 90), (146, 136, 128)], "roche")
        s.matiere("fer", [(96, 100, 104), (128, 132, 134), (160, 164, 164), (196, 200, 198)], "roche")
        s.matiere("os_use", [(150, 152, 132), (180, 182, 160), (206, 208, 186), (230, 232, 214)], "os")
        s.matiere("dent", [(196, 194, 170), (220, 218, 196), (240, 238, 220), (252, 250, 238)], "os")
        s.matiere("oeil", [(206, 226, 224), (234, 246, 244), (255, 255, 255)])
        s.matiere("pupille", [(6, 20, 30), (12, 34, 48)])
        s.matiere("etiquette", [(206, 160, 30), (232, 190, 44), (250, 214, 76), (255, 236, 140)])
        s.matiere("bouchon", [(150, 26, 30), (186, 36, 38), (216, 54, 50), (240, 92, 80)])
        s.matiere("metal", [(170, 178, 182), (200, 208, 210), (226, 232, 232), (250, 252, 252)])

    # ---- échelle à trois nombres : (largeur, hauteur, profondeur)
    def _monde(s, v, arreter=None):
        W = {}
        for n in s.ordre:
            b, (r, p, e) = s.groupes[n], v.get(n, (np.zeros(3), np.zeros(3), 1.))
            L = matrice(t=b["pivot"] + p * np.array([-1, 1, 1])) @ matrice(tourner(b["rot"] + r * SIGNES)) @ np.diag([*np.broadcast_to(e, 3), 1]) @ matrice(t=-b["pivot"])
            W[n] = (W[b["parent"]] if b["parent"] else np.eye(4)) @ L
        return W

    def _valeurs(s, pose):
        q, ech = dict(pose), {}
        for n in s.ordre:
            if n + "*" in q:
                ech[n] = np.array(np.broadcast_to(np.asarray(q[n + "*"], float), 3))
                q[n + "*"] = 1
        v = super()._valeurs(q)
        for n, e in ech.items():
            r, p, _ = v[n]
            v[n] = (r, p, e)
        return v

    def _au_dessus_du_sol(s, v, g):
        if g in s.groupes:
            super()._au_dessus_du_sol(v, g)

    def par_cles(s, nom, duree, cles, boucle=False, tenir=False):
        """Comme d'habitude, mais "groupe*" accepte trois nombres."""
        propre = [(t, {k: (np.array(w, float) if k.endswith("*") else w) for k, w in p.items()}, *c) for t, p, *c in cles]
        super().par_cles(nom, duree, propre, boucle, tenir)

    # ---- la peau
    def _face(s, c, face, w, h):
        a = OPACITE.get(c["mat"])
        if a is None:
            return super()._face(c, face, w, h)
        P, r = np.array(s.matieres[c["mat"]][0], float), s.r
        yy, xx = np.mgrid[0:h, 0:w]
        bord = np.minimum(np.minimum(xx, w - 1 - xx), np.minimum(yy, h - 1 - yy))
        gros = lambda e: np.kron(r.random((h // e + 2, w // e + 2)), np.ones((e, e)))[r.integers(e):, r.integers(e):][:h, :w]
        q = .42 + .22 * (gros(4) - .5) + .16 * (gros(2) - .5) + {"up": .16, "down": -.2}.get(face, .14 - .3 * yy / max(h - 1, 1))
        k = np.clip((q * len(P)).astype(int), 0, len(P) - 1)
        im = np.zeros((h, w, 4), np.uint8)
        op = np.full((h, w), float(a)) + 26 * (gros(3) - .5)
        if min(w, h) > 5:                                                       # un liseré clair, comme une goutte à contre-jour
            k = np.where(bord == 0, len(P) - 2, k)
            op = np.where(bord == 0, a + 55, np.where(bord == 1, a + 18, op))
            for _ in range(max(1, w * h // 190)):                               # bulles
                x, y = r.integers(2, max(3, w - 3)), r.integers(2, max(3, h - 3))
                k[y, x], op[y, x] = len(P) - 1, min(255, a + 80)
                if r.random() < .5 and x + 1 < w - 1:
                    k[y, x + 1], op[y, x + 1] = len(P) - 1, min(255, a + 60)
            if face not in ("down",):                                           # reflet en haut à gauche
                L = max(2, w // 5)
                k[2, 2:2 + L], op[2, 2:2 + L] = len(P) - 1, 235
                k[3:3 + max(1, h // 8), 2], op[3:3 + max(1, h // 8), 2] = len(P) - 1, 235
        im[..., :3], im[..., 3] = P[k], np.clip(op, 40, 250)
        return im


# ------------------------------------------------------------------ ce qu'ils ont avalé. Chaque objet a son groupe : (x, y, z) et sa rotation
def crane(M, nom, p, parent, rot=(0, 0, 0), casque=False):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_os", (x - 4, y - 3, z - 4), (8, 7, 8), "os_use", motifs=dessin(["........", "........", ".nn..nn.", ".nn..nn.", "...nn...", "........", ".n.n.n.n"], {"n": ("creux", 0)}))
    if casque:
        M.cube(nom, nom + "_casque", (x - 4, y - .5, z - 4), (8, 5, 8), "rouille", gonfle=.7, motifs=dessin(["........", "........", "........", "..f..f..", ".ff..ff."], {"f": ("os_use", 1)}))


def cotes(M, nom, p, parent, rot=(0, 0, 0)):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_dos", (x - 1, y - 6, z), (2, 13, 2), "os_use")
    for i in range(4):
        M.cube(nom, f"{nom}_{i}", (x - 4 + i * .3, y + 3 - 3 * i, z - 3), (8 - (i > 2), 1, 5), "os_use", gonfle=.1 + .05 * i)


def os_long(M, nom, p, parent, rot=(0, 0, 0), L=10):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_fut", (x - 1, y - L // 2, z - 1), (2, L, 2), "os_use")
    for s in (-1, 1):
        M.cube(nom, f"{nom}_bout{s}", (x - 1.5, y + s * L / 2 - 1, z - 1.5), (3, 2, 3), "os_use")


def epee(M, nom, p, parent, rot=(0, 0, 0), L=16, matiere="rouille"):
    """Pointe en haut ; p = la garde."""
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_lame", (x - 1.5, y + .5, z - .5), (3, L, 1), matiere, motifs=dessin([".f.", ".f.", "ff.", ".f."], {"f": ("fer", 3)}, ["north", "south"], v=2))
    M.cube(nom, nom + "_garde", (x - 3.5, y - 1, z - 1), (7, 2, 2), "rouille")
    M.cube(nom, nom + "_poignee", (x - 1, y - 6, z - 1), (2, 5, 2), "cuir")


def casque(M, nom, p, parent, rot=(0, 0, 0), matiere="rouille", plumet=False):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_calotte", (x - 5, y - 1, z - 5), (10, 6, 10), matiere)
    M.paire(nom, nom + "_joue", (x + 3.2, y - 5, z - 4.8), (2, 5, 6), matiere) if x == 0 else [M.cube(nom, f"{nom}_joue{s}", (x + s * 4.1 - 1, y - 5, z - 4.8), (2, 5, 6), matiere) for s in (-1, 1)]
    M.cube(nom, nom + "_nez", (x - 1, y - 4, z - 5.3), (2, 4, 1), matiere)
    if plumet:
        M.cube(nom, nom + "_plumet", (x - 1, y + 4.6, z - 4), (2, 5, 9), "rouge", franges=0)


def bouclier(M, nom, p, parent, rot=(0, 0, 0)):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_bois", (x - 6, y - 9, z - 1), (12, 18, 2), "bois", motifs=dessin(["ffffffffffff", "f..........f", "f....rr....f", "f...rrrr...f", "f..rrrrrr..f", "f..rrrrrr..f", "f...rrrr...f", "f....rr....f"], {"f": ("rouille", 2), "r": ("rouge", 2)}, ["north", "south"], v=2))
    M.cube(nom, nom + "_umbo", (x - 2, y - 2, z - 2.5), (4, 4, 2), "rouille")


def botte(M, nom, p, parent, rot=(0, 0, 0)):
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_tige", (x - 2, y, z - 2), (4, 6, 4), "cuir")
    M.cube(nom, nom + "_pied", (x - 2, y - 2.1, z - 5), (4, 3, 7), "cuir", gonfle=.05)


def tube(M, nom, p, parent, rot=(0, 0, 0), e=1):
    """Le fameux tube de lubrifiant. Bouchon en bas, comme un tube posé debout."""
    M.os(nom, p, parent, rot)
    x, y, z = p
    M.cube(nom, nom + "_bouchon", (x - 2, y - 9, z - 2), (4, 3, 4), "bouchon")
    M.cube(nom, nom + "_col", (x - 1, y - 6.4, z - 1), (2, 1, 2), "metal")
    M.cube(nom, nom + "_corps", (x - 3, y - 5.6, z - 2), (6, 9, 4), "metal", motifs=[dessin(["......", "eeeeee", "eegeee", "eggeee", "eggeee", "eeeeee", "......"], {"e": ("etiquette", 2), "g": ("gel_dense", 1)}, ["north", "south"], v=1),
                                                                                    dessin(["....", "eeee", "eeee", "eeee", "eeee", "eeee"], {"e": ("etiquette", 1)}, ["east", "west"], v=1)])
    M.cube(nom, nom + "_plat", (x - 3.5, y + 3.3, z - 1), (7, 3, 2), "metal")
    M.cube(nom, nom + "_pli", (x - 4, y + 6.2, z - .5), (8, 2, 1), "metal")


def ecraser(h):
    """Échelle d'un slime comprimé à la hauteur h : il s'élargit d'autant, son volume ne change pas."""
    return np.array([h ** -.5, h, h ** -.5])
