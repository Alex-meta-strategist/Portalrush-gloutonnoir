"""Collegoutte : une goutte de slime grosse comme un chien, qui avance en sautillant. Elle a gardé un os et une pièce d'or."""
import math

from dessiner_monstres import arret, elan
from gel import SORTIE, Slime, dessin, ecraser, os_long, vague

M = Slime("collegoutte", 21)
M.genre, M.baisse, M.taille = "goutte", 0, 1
M.os("root", (0, 0, 0))
M.os("body", (0, 0, 0), "root")
M.cube("body", "ventre", (-7, 0, -7), (14, 11, 14), "gel")
M.cube("body", "jupe", (-8, .1, -8), (16, 3, 16), "gel_clair")
M.cube("body", "epaule", (-5, 10.9, -5), (10, 3, 10), "gel")
M.os("pointe", (0, 13.6, 0), "body")
M.cube("pointe", "pointe", (-3, 13.6, -2.6), (6, 3, 6), "gel")
M.os("pointe_bout", (0, 16.4, .6), "pointe", rot=(-22, 0, 0))
M.cube("pointe_bout", "pointe_bout", (-1.5, 16.2, -.8), (3, 4, 3), "gel_dense")
M.souple("pointe", (0, 17, 1), raideur=90, amorti=5, bornes=(-35, 35))
M.souple("pointe_bout", (0, 21, 2), raideur=70, amorti=4, bornes=(-40, 40))

# le dedans : un noyau sombre, un os, une pièce
M.os("dedans", (0, 5, 0), "body")
M.cube("dedans", "noyau", (-3, 2.4, -1), (6, 5, 5), "noyau", lueur=0)
os_long(M, "os_avale", (3.6, 5.8, -1), "dedans", rot=(24, 0, 34), L=6)
M.cube("dedans", "piece", (-5.6, 6.4, 1), (3, 3, 1), "or", tourne=(0, 30, 20))

# le visage, posé sur la peau : deux gros yeux et une petite bouche
M.os("visage", (0, 6, -7), "body")
oeil = dessin(["ooo.", "opp.", "opp.", "...."], {"p": ("pupille", 0), "o": ("oeil", 2)})
M.paire("visage", "oeil", (1.4, 5, -7.8), (4, 4, 1), "oeil", motifs=dessin(["....", ".pp.", ".pp.", "...."], {"p": ("pupille", 0)}))
M.cube("visage", "bouche", (-2, 1.9, -7.6), (4, 2, 1), "creux", motifs=dessin([".d..", "...."], {"d": ("dent", 3)}))
M.cube("visage", "langue", (-.5, 1, -8), (2, 2, 1), "gel_dense")

G = {"dedans": (0, 0, 0)}


def dedans(u):
    return {"dedans": (8 * vague(u, .2), 25 * vague(u), 6 * vague(u, .4)), "dedans@": (0, .6 * vague(2 * u, .1), 0)}


M.animation("idle", 2.4, lambda t: {"body*": ecraser(1 + .05 * vague(2 * t / 2.4)), "body": (0, 0, 1.5 * vague(t / 2.4)), "visage@": (.5 * vague(t / 2.4, .2), .3 * vague(2 * t / 2.4, .15), 0), **dedans(t / 2.4)}, boucle=True)


def bonds(D, haut, penche):
    """Se tasse, s'étire en l'air, s'écrase à l'arrivée."""
    def f(t):
        p = t / D
        if p < .34:
            u = p / .34
            h, y, x = 1 - .3 * math.sin(math.pi * u) ** 1.2, 0, penche * (.2 - .6 * u)
        else:
            u = (p - .34) / .66
            h, y, x = 1 + .2 * math.cos(math.pi * (u - .12) * 1.15) ** 2 * (1 - .4 * u), haut * 4 * u * (1 - u), penche * (.8 - 1.5 * u)
        return {"body*": ecraser(h), "body@": (0, y, 0), "body": (x, 0, 0), "dedans@": (0, -1.2 * math.sin(math.pi * 2 * p), 0), "dedans": (20 * vague(p), 0, 0), "visage@": (0, -.7 * math.cos(2 * math.pi * p), 0)}
    return f


M.animation("walk", .8, bonds(.8, 6, 8), boucle=True)
M.animation("run", .6, bonds(.6, 9, 15), boucle=True)
M.par_cles("death", 1.3, [(0, {}), (.16, {"body*": ecraser(1.35), "body@": (0, 2, 0), "visage*": 1.2}, arret), (.42, {"body*": (1.7, .22, 1.7), "dedans@": (0, -1, 0), "visage*": (1.2, .5, 1)}, elan),
                          (.6, {"body*": (1.55, .32, 1.55), "dedans@": (0, -1, 0), "visage*": (1, .4, 1)}), (.8, {"body*": (1.8, .14, 1.8), "visage*": (.8, .2, .6)}), (1.3, {"body*": (1.95, .04, 1.95), "visage*": (.3, .1, .3)})], tenir=True)
M._attaque("bisou", .75, [(0, {}), (.36, {"body*": ecraser(.7), "body@": (0, 0, 3), "body": (-10, 0, 0)}, arret), (.44, {"body*": ecraser(.66), "body@": (0, 0, 3.4), "body": (-12, 0, 0)}),
                          (.58, {"body*": (1.05, 1.1, 1.2), "body@": (0, 3, -8), "body": (24, 0, 0), "visage*": 1.25}, elan), (.72, {"body*": ecraser(.8), "body@": (0, 0, -5), "body": (8, 0, 0)}, arret), (1, {})], .56)
tasse, vol = {"body*": ecraser(.55)}, {"body*": ecraser(1.4), "body": (-20, 0, 0), "body@": (0, 2, 0)}
M.par_cles("pounce_prepare", .5, [(0, {}), (.3, tasse, arret), (.4, tasse), (.5, vol, elan)])
M.par_cles("pounce_air", .45, [(0, vol), (.2, {"body*": ecraser(1.15), "body": (6, 0, 0), "body@": (0, 2, 0), "visage*": 1.15}), (.45, {"body*": ecraser(1.2), "body": (26, 0, 0), "body@": (0, 1, 0), "visage*": 1.3})], tenir=True)
M.par_cles("pounce_land", .8, [(0, {"body*": ecraser(1.2), "body": (26, 0, 0), "body@": (0, 1, 0), "visage*": 1.3}), (.12, {"body*": (1.6, .4, 1.6)}, arret), (.3, {"body*": ecraser(1.25), "body@": (0, 2, 0)}), (.48, {"body*": ecraser(.82)}), (.64, {"body*": ecraser(1.06)}), (.8, {})])
M._attaque("spawn", .8, [(0, {"body*": (.3, .05, .3)}), (.4, {"body*": ecraser(1.5), "body@": (0, 5, 0)}, arret), (.62, {"body*": ecraser(.65)}, elan), (.8, {"body*": ecraser(1.12)}), (1, {})], .4)
M.enregistrer(SORTIE / "collegoutte.bbmodel")
