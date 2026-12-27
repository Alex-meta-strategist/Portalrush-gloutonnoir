"""Crachecolle : un escargot de slime dont la coquille est un coffre avalé. Il gonfle les joues et crache de la colle."""
from dessiner_monstres import arret, elan
from gel import SORTIE, Slime, dessin, ecraser, epee, vague

M = Slime("crachecolle", 47)
M.genre, M.baisse, M.taille = "limace", 0, 1
M.os("root", (0, 0, 0))
M.os("body", (0, 0, 0), "root")
M.cube("body", "sole", (-7, .05, -9), (14, 3, 24), "gel_dense")
M.cube("body", "dos", (-6, 2.9, -7), (12, 5, 18), "gel")
M.os("queue", (0, 1.6, 14), "body")
M.cube("queue", "queue", (-4, .15, 13), (8, 3, 7), "gel")
M.cube("queue", "queue_bout", (-2, .2, 19.6), (4, 2, 4), "gel_clair")

# la coquille : un vrai coffre, avec ses ferrures, de travers
M.os("coffre", (0, 12, 4), "root", rot=(-8, 0, 7))                        # posé sur le slime, pas dedans : il ne s'écrase pas avec lui
M.cube("coffre", "caisse", (-7, 6.8, -3), (14, 8, 13), "bois", motifs=dessin(["ff..........ff", "f............f", "f............f", "f............f", "f............f", "f............f", "f............f", "ff..........ff"], {"f": ("rouille", 1)}, ["north", "south"]))
M.os("couvercle", (0, 14.8, 10), "coffre")
M.cube("couvercle", "couvercle", (-7.3, 14.7, -3.3), (15, 5, 14), "bois_rouge", motifs=dessin(["fffffffffffffff", "f.............f"], {"f": ("rouille", 2)}, ["north", "south", "east", "west"], v=3))
M.cube("couvercle", "serrure", (-1.5, 12.6, -4.4), (3, 5, 1), "or", motifs=dessin(["...", ".n.", ".n."], {"n": ("pupille", 0)}, v=1))
M.paire("coffre", "ferrure", (4, 6.6, -3.4), (2, 8, 14), "rouille", gonfle=.05)
M.cube("coffre", "bave_coffre", (-5, 14.2, -3.6), (9, 2, 13), "bave", franges=0)
epee(M, "epee_plantee", (4, 21, 6), "couvercle", rot=(200, 20, 12), L=9)

# le cou et la tête, tout en joues
M.os("cou", (0, 6, -6), "body")
M.cube("cou", "cou", (-4, 4, -10), (8, 10, 7), "gel")
M.os("head", (0, 13, -8), "cou")
M.cube("head", "tete", (-5, 11, -14), (10, 8, 10), "gel")
M.cube("head", "noyau", (-2, 13, -10), (4, 4, 4), "noyau")
M.os("joues", (0, 14, -11), "head")
M.paire("joues", "joue", (3.4, 11.6, -13.4), (4, 5, 6), "gel_clair")
M.os("trompe", (0, 14, -14), "head")
M.cube("trompe", "trompe", (-2, 12, -17), (4, 4, 4), "gel_dense")
M.cube("trompe", "levre", (-3, 11, -18.4), (6, 6, 2), "gel_clair")
M.cube("trompe", "trou", (-1.5, 12.5, -18.7), (3, 3, 1), "creux")
for c, s in ((1, "_right"), (-1, "_left")):                                    # deux yeux au bout de tiges
    M.os("tige" + s, (3 * c, 18.6, -10), "head")
    M.cube("tige" + s, "tige" + s, (3 * c - 1, 18.4, -11), (2, 6, 2), "gel_dense")
    M.cube("tige" + s, "oeil" + s, (3 * c - 2, 24, -12.4), (4, 4, 4), "oeil", motifs=dessin(["....", ".pp.", ".pp.", "...."], {"p": ("pupille", 0)}))
    M.souple("tige" + s, (3 * c, 26, -10), raideur=80, amorti=5, bornes=(-35, 35))

# le crachat, caché : il sert de modèle au projectile
M.os("crachat", (0, 0, 0), "root")
M.cube("crachat", "boule", (-3, -3, -3), (6, 6, 6), "bave")
M.cube("crachat", "coeur", (-1.5, -1.5, -1.5), (3, 3, 3), "gel_dense")
M.cube("crachat", "trainee", (-2, -2, 3), (4, 4, 3), "gel_clair")

vieux = M.animation


def animation(nom, duree, f, boucle=False, tenir=False):
    vieux(nom, duree, lambda t: {**f(t), "crachat*": 0}, boucle, tenir)


M.animation = animation
M.animation("idle", 3, lambda t: {"body*": ecraser(1 + .025 * vague(2 * t / 3)), "cou": (3 * vague(t / 3), 5 * vague(t / 3, .2), 0), "head": (-3 * vague(t / 3, .1), 9 * vague(t / 3, .1), 0), "joues*": 1 + .05 * vague(2 * t / 3), "trompe": (4 * vague(2 * t / 3), 0, 0),
                                  "coffre": (0, 0, 1.6 * vague(t / 3, .3)), "couvercle": (-3 - 3 * vague(2 * t / 3, .2), 0, 0), "tige_right": (6 * vague(t / 3), 0, 6), "tige_left": (6 * vague(t / 3, .5), 0, -6)}, boucle=True)
M.animation("walk", 1.2, lambda t: {"body*": (1 - .05 * vague(t / 1.2), 1 - .04 * vague(t / 1.2, .1), 1 + .13 * vague(t / 1.2)), "body@": (0, 0, -1.6 * vague(t / 1.2, .25)), "cou": (9 + 6 * vague(t / 1.2, .1), 0, 0), "head": (-8 - 5 * vague(t / 1.2, .15), 0, 3 * vague(t / 1.2)),
                                    "queue": (3 * vague(t / 1.2, .4), 6 * vague(t / 1.2), 0), "coffre": (3 * vague(t / 1.2, .3), 0, 4 * vague(t / 1.2, .1)), "couvercle": (-4 - 4 * vague(t / 1.2, .4), 0, 0), "tige_right": (0, 0, 5), "tige_left": (0, 0, -5)}, boucle=True)
M._attaque("crache", 1.5, [(0, {}), (.3, {"cou": (-16, 0, 0), "head": (-14, 0, 0), "joues*": 1.7, "trompe*": (.8, .8, .6), "body@": (0, 0, 1.5), "tige_right": (-20, 0, 14), "tige_left": (-20, 0, -14)}, arret),
                           (.44, {"cou": (-20, 0, 0), "head": (-16, 0, 0), "joues*": 2.05, "trompe*": (.7, .7, .5), "body@": (0, 0, 2), "tige_right": (-24, 0, 18), "tige_left": (-24, 0, -18), "couvercle": (-10, 0, 0)}),
                           (.52, {"cou": (24, 0, 0), "head": (-22, 0, 0), "joues*": .7, "trompe*": (1.35, 1.35, 1.7), "body@": (0, 0, -2.5), "tige_right": (30, 0, 4), "tige_left": (30, 0, -4), "couvercle": (-34, 0, 0)}, elan),
                           (.66, {"cou": (16, 0, 0), "head": (-14, 0, 0), "joues*": .85, "trompe*": (1.1, 1.1, 1.2), "body@": (0, 0, -1.5), "couvercle": (-8, 0, 0)}), (1, {})], .52)
M._attaque("claque", 1.1, [(0, {}), (.3, {"coffre": (16, 0, 0), "couvercle": (-62, 0, 0), "cou": (-24, 0, 0), "body@": (0, 0, 3), "body": (-8, 0, 0)}, arret), (.42, {"coffre": (18, 0, 0), "couvercle": (-74, 0, 0), "cou": (-28, 0, 0), "body@": (0, 0, 3.4), "body": (-9, 0, 0)}),
                           (.53, {"coffre": (-20, 0, 0), "couvercle": (2, 0, 0), "cou": (38, 0, 0), "head": (14, 0, 0), "body@": (0, 2, -7), "body": (12, 0, 0)}, elan), (.68, {"coffre": (-8, 0, 0), "couvercle": (-10, 0, 0), "cou": (26, 0, 0), "body@": (0, 0, -4), "body": (5, 0, 0)}, arret), (1, {})], .52)
M.par_cles("death", 1.8, [(0, {}), (.25, {"cou": (-34, 0, 14), "head": (-20, 0, 10), "joues*": 1.5, "body*": ecraser(1.12)}, arret), (.7, {"cou": (58, 0, 20), "head": (30, 0, 0), "joues*": .6, "body*": (1.3, .5, 1.2), "coffre": (0, 0, 14), "coffre@": (0, -2.4, 0), "tige_right": (60, 0, 30), "tige_left": (60, 0, -40)}, elan),
                          (1, {"cou": (64, 0, 24), "head": (34, 0, 0), "joues*": .5, "body*": (1.5, .3, 1.35), "coffre": (4, 0, 20), "coffre@": (0, -5.4, 0), "couvercle": (-70, 0, 0), "tige_right": (70, 0, 40), "tige_left": (70, 0, -50)}),
                          (1.8, {"cou": (66, 0, 24), "head": (34, 0, 0), "joues*": .3, "body*": (1.7, .1, 1.5), "coffre": (6, 0, 22), "coffre@": (0, -6, 0), "couvercle": (-96, 0, 0), "tige_right": (74, 0, 40), "tige_left": (74, 0, -50)})], tenir=True)
M.enregistrer(SORTIE / "crachecolle.bbmodel")
