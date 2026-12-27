"""Digérouille : un aventurier à moitié digéré. Son armure rouille, ses côtes se voient à travers, et il garde son ticket de file d'attente."""
from gel import SORTIE, Slime, casque, cotes, crane, dessin, os_long

M = Slime("digerouille", 34)
M.bipede(hanches=12, epaules=24, ecart_epaules=7, ecart_jambes=2.6, tete=25.5)

# le tronc : du gel, avec les côtes dedans
M.cube("body", "bassin", (-4.5, 10.5, -3), (9, 5, 6), "gel_dense")
M.cube("body", "ceinture", (-5, 13.4, -3.4), (10, 2, 7), "cuir", motifs=dessin(["...oo..."], {"o": ("or", 2)}, u=1))
cotes(M, "cotes", (0, 19.6, 0), "torso")
M.cube("torso", "ventre", (-4.5, 14.8, -3), (9, 4, 6), "gel")
M.cube("torso", "poitrine", (-5.5, 18.6, -4), (11, 7, 8), "gel")
# un reste de plastron, d'un seul côté
M.cube("torso", "plastron", (-.5, 17.4, -4.6), (7, 8, 9), "rouille", franges=2, motifs=dessin([".f.....", "..ff...", ".....f."], {"f": ("fer", 2)}, ["north", "south"]))
M.cube("torso", "sangle", (-6, 21.4, -4.3), (6, 2, 9), "cuir")
M.cube("torso", "epauliere", (5, 23, -3.6), (6, 4, 7), "rouille", tourne=(0, 0, -12))
M.cube("torso", "epauliere_bord", (6.2, 21.6, -4), (6, 2, 8), "fer", tourne=(0, 0, -12))
# le ticket, épinglé sur le coeur
M.cube("torso", "ticket", (-4.8, 18.4, -4.9), (4, 5, 1), "blanc", motifs=dessin(["....", "nn.n", ".n.n", "nn.n", "...."], {"n": ("pupille", 0)}))
# une bulle qui gonfle dans le dos
M.cube("torso", "bosse", (-4.5, 17, 3.4), (7, 7, 4), "gel_clair")

# la tête : un crâne dans une goutte, sous un casque trop grand
crane(M, "crane", (0, 28.6, 0), "head")
M.cube("head", "goutte", (-5, 24.6, -5), (10, 9, 10), "gel")
M.cube("head", "casque", (-5, 33, -5), (10, 4, 10), "rouille", gonfle=.35, motifs=dessin(["..........", "..f...ff..", ".ff......."], {"f": ("fer", 2)}))
M.cube("head", "bord", (-6, 32, -6), (12, 2, 12), "fer", gonfle=.1)
M.paire("head", "corne_manquante", (5.4, 33.6, -1), (3, 2, 2), "corne")
M.cube("head", "corne", (8.2, 33.4, -1), (2, 5, 2), "corne", tourne=(0, 0, -10))
M.os("fx_yeux", (0, 28.4, -4.4), "head")
M.matiere("regard", [(150, 250, 240), (200, 255, 250), (240, 255, 255)], "lueur")
M.paire("fx_yeux", "regard", (1.2, 28, -5.35), (2, 2, 1), "regard")

# bras droit : encore de la chair et du fer. Bras gauche : il ne reste que l'os dans le gel
M.membre("arm", 4, 4, "gel", haut=1.5)
M.membre("forearm", 4, 4, "gel_dense", haut=.5, gonfle=-.15)
M.cube("forearm_right", "brassard", (4.6, 11.8, -2.4), (5, 5, 5), "rouille", gonfle=.1, franges=1)
for n, L in (("arm_left", 6), ("forearm_left", 5)):
    x, y, z = M.groupes[n]["pivot"]
    os_long(M, "os_" + n, (x, y - 2.6, z), n, L=L)
M.membre("main", 4, 4, "gel_dense", haut=.6, longueur=3, gonfle=.15)
M.os("goutte_main", (-7, 7.6, 0), "main_left")
M.cube("goutte_main", "goutte_main", (-8.5, 2.6, -1.5), (3, 5, 3), "gel_clair")
M.souple("goutte_main", (-7, 2, 0), raideur=50, amorti=4)

# l'épée, rongée comme une pomme
M.os("epee", (7, 9.5, -.4), "main_right")
M.cube("epee", "poignee", (6, 8.4, -3), (2, 2, 6), "cuir")
M.cube("epee", "garde", (3.5, 8.2, -4.4), (7, 2, 2), "rouille")
M.cube("epee", "lame", (5.6, 8.9, -15.4), (3, 1, 11), "rouille", motifs=dessin(["f..", ".f.", ".f.", "ff.", "..f", ".f.", ".ff"], {"f": ("fer", 2)}, ["up", "down"]))
M.cube("epee", "lame_rongee", (7, 8.95, -19), (2, 1, 4), "fer")
M.cube("epee", "morsure", (4.4, 8.6, -10.3), (2, 1, 3), "gel_clair", gonfle=.25)

# les jambes : des bottes de fer pleines de slime
M.membre("leg", 4, 5, "gel", haut=1)
M.membre("shin", 5, 5, "rouille", haut=.4, bas=.2, motifs=dessin([".....", "f...f", "..f.."], {"f": ("fer", 2)}, ["north", "south", "east", "west"]))
M.pied("foot", 5, 7, "rouille", talon=2.5, gonfle=.12)
M.os("flaque", (0, .2, 0), "root")
M.cube("flaque", "flaque", (-7, .05, -6), (14, 1, 13), "bave")
M.os("pagne", (0, 13.6, -3.6), "body")
M.cube("pagne", "pagne", (-3.5, 5.6, -4), (7, 8, 1), "tissu", franges=4)
M.pan("pagne", -1)

M.garde.update(torso=(12, 0, -4), head=(-4, 0, 9), arm_right=(-10, 0, 9), arm_left=(-26, 0, -8), forearm_right=(-30, 0, 0), forearm_left=(-20, 0, 0))
M.tient("epee", repos=20)
vieux = M.animation


def animation(nom, duree, f, boucle=False, tenir=False):
    """La flaque sous ses pieds le suit et l'avale quand il tombe."""
    def g(t):
        u, q = t / duree, dict(f(t))
        q["flaque*"] = (1 + .5 * u, 1, 1 + .6 * u) if nom == "death" else (.85, 1, .85)
        if nom == "death" and u > .62:
            k = (u - .62) / .38
            q["body@"] = tuple(a + b for a, b in zip(q.get("body@", (0, 0, 0)), (0, -4.5 * k, 0)))
        return q
    vieux(nom, duree, g, boucle, tenir)


M.animation = animation
M.animer_bipede(lourdeur=.75, penche=9, pas=3.8, course=False)
M.frappe_haute("attack", 1.25)
M.frappe_large("swing", 1.35)
M.enregistrer(SORTIE / "digerouille.bbmodel")
