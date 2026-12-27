"""Gluargantua, le bouchon du trou : une chenille de slime. Chaque anneau de son corps est fait de ceux qui n'ont jamais réussi à
passer. Elle marche dans leurs bottes et leurs épées lui font des poils. Dans sa gorge brille la seule chose qu'elle n'a pas pu
digérer : le tube de lubrifiant. On le voit pendant tout le combat, et c'est lui qu'on gagne."""
import numpy as np
from dessiner_monstres import arret, elan, doux
from gel import SORTIE, Slime, bouclier, casque, cotes, crane, dessin, ecraser, epee, os_long, tube, vague

M = Slime("gluargantua", 88)
M.genre, M.baisse, M.taille = "chenille", 0, 1
M.os("root", (0, 0, 0))
M.os("body", (0, 0, 0), "root")
# les anneaux posés au sol, de l'avant vers la queue : milieu en x, milieu en z, largeur, hauteur, longueur
ANNEAUX = [(0, -3, 40, 30, 20), (7, 21, 42, 32, 20), (12, 45, 38, 29, 20), (8, 68, 32, 24, 18), (-4, 88, 24, 17, 16)]
BAS, NA = 5, len(ANNEAUX)
for i, (x, z, w, h, d) in enumerate(ANNEAUX):
    a = f"anneau_{i}"
    M.os(a, (x, BAS, z), "body")
    peau = "gel" if i % 2 else "gel_clair"                                     # un anneau clair, un anneau plus foncé
    M.cube(a, a, (x - w // 2, BAS, z - d // 2), (w, h, d), peau)
    M.cube(a, a + "_dos", (x - w // 2 + 5, BAS + h - .2, z - d // 2 + 2), (w - 10, 4, d - 4), peau)
    M.cube(a, a + "_crete", (x - w // 2 + 11, BAS + h + 3.6, z - d // 2 + 5), (w - 22, 3, d - 10), "gel_dense")
    M.cube(a, a + "_flanc", (x - w // 2 - 4, BAS + 5, z - d // 2 + 3), (w + 8, h - 13, d - 6), peau)
    if i < NA - 1:
        M.cube(a, a + "_pli", (x - w // 2 + 6, BAS + 3, z + d // 2 - 1), (w - 12, h - 10, 8), "gel_dense")          # le pli sombre entre deux anneaux
    for c in (1, -1):                                                          # une tache ronde sur chaque flanc
        M.cube(a, f"{a}_tache{c}", (x + c * (w // 2 + 4) - (1 if c < 0 else 0), BAS + h // 2 - 4, z - 3), (1, 6, 6), "etiquette", gonfle=.1)
    # une paire de pattes par anneau, chacune dans une botte volée, jamais deux pareilles
    p = f"pattes_{i}"
    M.os(p, (x, BAS + 2, z), "body")
    for c in (1, -1):
        px = x + c * (w // 2 - 3)
        fer = (i + (c > 0)) % 2
        M.cube(p, f"{p}_moignon{c}", (px - 3.5, 3, z - 3.5), (7, 6, 7), "gel_dense")
        M.cube(p, f"{p}_tige{c}", (px - 3, 2.2, z - 3), (6, 4, 6), "rouille" if fer else "cuir", gonfle=.7)
        M.cube(p, f"{p}_pied{c}", (px - 3, .1, z - 7), (6, 3, 10), "rouille" if fer else "cuir", gonfle=.1)

# l'avant se dresse, comme une chenille qui cherche une feuille
M.os("cou", (0, 26, -10), "body", rot=(8, 0, 0))
M.cube("cou", "cou", (-17, 20, -29), (34, 24, 22), "gel")
M.cube("cou", "cou_flanc", (-21, 24, -25), (42, 14, 14), "gel")
for c in (1, -1):                                                              # deux petits bras gantés, qui s'agitent pour rien
    s = "_right" if c > 0 else "_left"
    M.os("bras" + s, (18 * c, 27, -24), "cou", rot=(-50, -14 * c, 0))
    M.cube("bras" + s, "bras" + s, (18 * c - 3, 16, -27), (6, 12, 6), "gel_dense")
    M.cube("bras" + s, "gant" + s, (18 * c - 4, 11, -28), (8, 6, 8), "rouille" if c > 0 else "cuir")
M.os("head", (0, 42, -17), "cou", rot=(-8, 0, 0))
M.cube("head", "tete", (-20, 43, -42), (40, 24, 30), "gel")
M.cube("head", "front", (-15, 66.8, -38), (30, 5, 23), "gel_clair")
M.cube("head", "joues", (-23, 46, -36), (46, 13, 18), "gel_clair")
# la gueule
M.os("gueule", (0, 55, -41), "head")
M.cube("gueule", "fond", (-16, 40.6, -43.4), (32, 14, 2), "creux")
M.cube("gueule", "luette", (-3, 47, -44.2), (5, 7, 2), "gel_dense")
M.os("dents_haut", (0, 55, -42), "head")
M.cube("dents_haut", "levre_haut", (-19, 53.6, -46), (38, 4, 6), "gel_dense")
for i, (x, h, l) in enumerate(((-16, 6, 4), (-10, 4, 3), (-5, 7, 4), (2, 4, 3), (6, 8, 4), (12, 5, 3))):
    M.cube("dents_haut", f"dent_h{i}", (x, 54 - h, -45), (l, h, 3), "dent")
M.os("machoire", (0, 42, -24), "head")
M.cube("machoire", "machoire", (-18, 36.4, -46), (36, 6, 26), "gel_dense")
M.cube("machoire", "langue", (-6, 41.6, -47), (12, 3, 18), "bouchon")
for i, (x, h, l) in enumerate(((-14, 5, 3), (-9, 4, 3), (7, 4, 3), (11, 6, 4))):
    M.cube("machoire", f"dent_b{i}", (x, 42, -45.4), (l, h, 3), "dent")
for c in (1, -1):                                                              # mandibules
    s = "_right" if c > 0 else "_left"
    M.os("mandibule" + s, (20 * c, 44, -38), "head")
    M.cube("mandibule" + s, "mandibule" + s, (20 * c - 3, 40, -50), (6, 7, 13), "corne")
    M.cube("mandibule" + s, "croc" + s, (17 * c - 3, 41, -55), (6, 5, 6), "os_use")
# les yeux : deux gros qui ne vont pas ensemble, et des petits de côté
M.os("yeux", (0, 61, -42), "head")
M.cube("yeux", "oeil_right", (4, 57.4, -45), (12, 11, 5), "oeil", motifs=dessin(["............"] * 3 + ["....pppp....", "...pppppp...", "...ppoopp...", "...pppppp...", "....pppp...."], {"p": ("pupille", 0), "o": ("oeil", 2)}))
M.cube("yeux", "oeil_left", (-14, 59, -44.6), (9, 9, 4), "oeil", motifs=dessin(["........."] * 3 + ["...ppp...", "...pop...", "...ppp..."], {"p": ("pupille", 0), "o": ("oeil", 2)}))
M.cube("yeux", "paupiere_right", (3, 66.6, -46), (14, 4, 7), "gel_dense", tourne=(0, 0, 9))
M.cube("yeux", "paupiere_left", (-15.5, 66, -45.6), (11, 3, 6), "gel_dense", tourne=(0, 0, -11))
for c in (1, -1):
    for i in range(2):
        M.cube("yeux", f"petit_oeil{c}{i}", (20 * c - (0 if c > 0 else 3), 58 + 4.5 * i, -39 + 6 * i), (3, 4, 4), "oeil", motifs=dessin(["....", ".pp.", ".pp."], {"p": ("pupille", 0)}, ["east", "west"]))
# les antennes
for c in (1, -1):
    s = "_right" if c > 0 else "_left"
    M.os("antenne" + s, (9 * c, 70, -30), "head", rot=(14, 0, -20 * c))
    M.cube("antenne" + s, "antenne" + s, (9 * c - 1.5, 70, -31.5), (3, 14, 3), "gel_dense")
    M.cube("antenne" + s, "boule" + s, (9 * c - 3, 83.6, -33), (6, 6, 6), "bave")
    M.souple("antenne" + s, (9 * c, 88, -30), raideur=70, amorti=4, bornes=(-45, 45))
casque(M, "casque_1", (0, 74, -24), "head", rot=(-8, 12, 4), plumet=True)

# ce qu'elle a avalé, un anneau après l'autre
M.os("avales_0", (0, 20, -2), "anneau_0")
crane(M, "crane_1", (-9, 23, -1), "avales_0", rot=(-10, 52, -16), casque=True)
cotes(M, "cotes_1", (6, 18, 1), "avales_0", rot=(20, -60, 24))
os_long(M, "os_1", (12, 12, -3), "avales_0", rot=(10, 40, 74), L=11)
M.os("avales_1", (7, 19, 21), "anneau_1")
bouclier(M, "bouclier_1", (18, 18, 21), "avales_1", rot=(10, 74, 12))
crane(M, "crane_2", (-4, 23, 20), "avales_1", rot=(20, 80, 16))
os_long(M, "os_2", (0, 11, 24), "avales_1", rot=(80, 10, 30), L=12)
M.os("avales_2", (12, 18, 45), "anneau_2")
M.os("panneau", (20, 18, 45), "avales_2", rot=(6, 82, 14))
M.cube("panneau", "planche", (14, 17, 44.5), (12, 7, 1), "bois", motifs=dessin(["............", ".n.nn.n..nn.", ".nn.n.nn.n..", "............", "..nnnnnn...."], {"n": ("pupille", 0)}, ["north", "south"], v=1))
M.cube("panneau", "piquet", (19, 9, 45), (2, 9, 1), "bois_noir")
cotes(M, "cotes_2", (5, 19, 45), "avales_2", rot=(40, 70, -30))
crane(M, "crane_3", (8, 26, 43), "avales_2", rot=(30, -150, 10))
M.os("avales_3", (8, 15, 68), "anneau_3")
casque(M, "casque_2", (11, 18, 68), "avales_3", rot=(150, 30, 20))
os_long(M, "os_3", (1, 13, 67), "avales_3", rot=(20, 0, -62), L=12)

# les poils : leurs épées, plantées dans le dos
for i, (x, y, z, r, a) in enumerate(((-11, 39, -3, (168, 10, 22), 0), (11, 39, 1, (196, -20, -22), 0), (-6, 41, 20, (174, 30, 24), 1), (19, 41, 23, (190, 0, -22), 1), (4, 38, 45, (172, -30, 16), 2), (21, 37, 43, (188, 20, -20), 2), (1, 32, 67, (166, 20, 20), 3), (15, 32, 69, (190, 0, -22), 3))):
    epee(M, f"poil_{i}", (x, y + 4, z), f"anneau_{a}", rot=r, L=10 + i % 3 * 2)
M.os("dard", (-4, 23, 92), "anneau_4", rot=(38, 0, 0))                            # au bout de la queue, une hallebarde
M.cube("dard", "hampe", (-5, 21, 91), (2, 18, 2), "bois_noir")
M.cube("dard", "fer", (-8, 35, 91.5), (8, 7, 1), "rouille")
M.cube("dard", "pointe", (-5, 41, 91.3), (2, 6, 1), "fer")

# le tube, dans la gorge. Il n'est pas accroché au cou, il le suit : quand elle fond, lui ne s'écrase pas
M.os("coeur", (0, 32, -18), "root")
tube(M, "fx_tube", (0, 32, -19), "coeur", rot=(0, 0, 16))

# le crachat, caché : modèle du projectile
M.os("gros_crachat", (0, 0, 0), "root")
M.cube("gros_crachat", "boule", (-6, -6, -6), (12, 12, 12), "bave")
M.cube("gros_crachat", "botte_crachee", (-2, -3, -3), (4, 6, 5), "cuir")
M.cube("gros_crachat", "trainee", (-4, -4, 6), (8, 8, 5), "gel_clair")

vieux = M.animation


def animation(nom, duree, f, boucle=False, tenir=False):
    """Ce qu'elle a avalé flotte sans cesse, le tube pulse, et chaque paire de pattes suit son anneau."""
    def g(t):
        u, q = t / duree, dict(f(t))
        n = round(duree / 1.8) or 1
        z = lambda a, d=0: a * vague(u * (1 if boucle else n / 2), d)
        for i in range(4):
            q.setdefault(f"avales_{i}", (z(6, .1 * i), z(12, .3 * i), z(6, .2 + .1 * i)))
            q.setdefault(f"avales_{i}@", (0, z(1.2, .25 * i), 0))
        if nom != "death":
            W_ = M._monde(M._valeurs({k: w for k, w in q.items() if k in ("body", "body@", "cou", "cou@")}))["cou"]
            c = M.groupes["coeur"]["pivot"]
            ou = (W_ @ np.array([*c, 1]))[:3] - c
            q["coeur@"], q["coeur"] = tuple(ou), (q.get("cou", (0, 0, 0))[0] * .6 + z(5), q.get("body", (0, 0, 0))[1] + z(20, .3), 0)
        q.setdefault("fx_tube*", 1 + .08 * vague(u * 2 * n))
        for i in range(NA):
            q.setdefault(f"pattes_{i}@", q.get(f"anneau_{i}@", (0, 0, 0)))
        q["gros_crachat*"] = 0
        return q
    vieux(nom, duree, g, boucle, tenir)


M.animation = animation
ouvre = lambda k: {"machoire": (30 * k, 0, 0), "gueule*": (1 + .04 * k, 1 + .3 * k, 1), "gueule@": (0, 0, 0), "mandibule_right": (0, -26 * k, 0), "mandibule_left": (0, 26 * k, 0)}
bosse = lambda p, c, l=.2: float(np.exp(-(((p - c + .5) % 1 - .5) / l) ** 2))     # une bosse qui passe, une fois par cycle


def onde(p, haut, serre=1., pas=.17):
    """L'ondulation de la chenille : la bosse part de la queue et remonte jusqu'à la tête."""
    q = {}
    for i in range(NA):
        c = (NA - 1 - i) * pas
        b, avance = bosse(p, c), bosse(p, c + .12) - bosse(p, c - .12)
        q[f"anneau_{i}@"] = (0, haut * b, -3.2 * serre * avance)
        q[f"anneau_{i}"] = (10 * serre * (bosse(p, c + .1) - bosse(p, c - .1)), 0, 0)
        q[f"anneau_{i}*"] = (1 - .05 * b * serre, 1 + .1 * b * serre, 1 - .1 * b * serre)
    c = NA * pas
    q["cou"] = (9 * serre * (bosse(p, c - .08) - bosse(p, c + .1)), 0, 0)
    q["cou@"] = (0, haut * .6 * bosse(p, c), -3 * serre * (bosse(p, c + .12) - bosse(p, c - .12)))
    return q


D = 3.6
M.animation("idle", D, lambda t: {**onde(t / D, 1.4, .3, .14), "cou": (3 * vague(t / D), 9 * vague(t / D, .1), 0), "head": (-3 * vague(t / D, .1), 7 * vague(t / D, .2), 5 * vague(t / D, .3)), **ouvre(.12 + .1 * vague(2 * t / D)), "bras_right": (14 * vague(3 * t / D), 0, 0), "bras_left": (14 * vague(3 * t / D, .4), 0, 0)}, boucle=True)
W = 1.3
M.animation("walk", W, lambda t: {**onde(t / W, 9), "head": (6 * vague(t / W, .4), 5 * vague(t / W), 4 * vague(t / W, .2)), **ouvre(.2 + .15 * vague(t / W)), "bras_right": (26 * vague(2 * t / W), 0, 0), "bras_left": (26 * vague(2 * t / W, .5), 0, 0)}, boucle=True)

recul = {"cou": (-30, 0, 0), "cou@": (0, 4, 4), "head": (-6, 0, 0), "anneau_0": (-10, 0, 0), "anneau_0*": (1.06, .92, 1.06), "bras_right": (-40, 0, 0), "bras_left": (-40, 0, 0)}
M._attaque("morsure", 1.3, [(0, {}), (.32, {**recul, **ouvre(.9)}, arret), (.42, {**recul, "cou": (-34, 0, 0), **ouvre(1.15)}),
                            (.54, {"cou": (46, 0, 0), "cou@": (0, 0, -9), "head": (-26, 0, 0), "anneau_0": (12, 0, 0), "anneau_0@": (0, 0, -5), "anneau_1@": (0, 0, -3), **ouvre(1.3), "bras_right": (30, 0, 0), "bras_left": (30, 0, 0)}, elan),
                            (.6, {"cou": (48, 0, 0), "cou@": (0, 0, -9), "head": (-24, 0, 0), "anneau_0": (12, 0, 0), "anneau_0@": (0, 0, -5), "anneau_1@": (0, 0, -3), **ouvre(-.05)}), (.74, {"cou": (30, 0, 8), "cou@": (0, 0, -5), "head": (-16, 0, -12), **ouvre(0)}, arret), (1, {})], .56)


def tour(t, T):
    """Elle tourne sur elle-même, et sa queue balaie tout."""
    u = t / T
    a = -26 * doux(min(1, u / .28)) if u < .28 else -26 + 386 * doux((u - .28) / .47) if u < .75 else 360
    k = max(0, np.sin(np.pi * np.clip((u - .24) / .55, 0, 1)))
    q = {"body": (0, a, 0), "cou": (14 * k, 26 * k, 0), "head": (0, 20 * k, 10 * k), **ouvre(.5 * k)}
    for i in range(NA):                                                        # la queue traîne derrière la rotation
        q[f"anneau_{i}"] = (0, -7 * i * k, 0)
        q[f"anneau_{i}@"] = (i * i * 1.5 * k, 2 * k, i * 1. * k)
    return q


M.animation("toupie", 1.7, lambda t: tour(t, 1.7))
M.impacts["toupie"] = [16, 20, 24]
debout = {"anneau_0": (-26, 0, 0), "anneau_0@": (0, 9, 6), "anneau_1": (-14, 0, 0), "anneau_1@": (0, 3, 0), "cou": (-34, 0, 0), "cou@": (0, 20, 14), "head": (-18, 0, 0), "bras_right": (-90, 0, 30), "bras_left": (-90, 0, -30)}
M._attaque("plat_ventre", 2.2, [(0, {}), (.18, {f"anneau_{i}*": ecraser(.82) for i in range(NA)} | {"cou": (16, 0, 0), "cou@": (0, -5, 0), "head": (10, 0, 0)}, arret), (.44, {**debout, **ouvre(.8)}, arret), (.52, {**debout, "cou": (-38, 0, 0), "cou@": (0, 23, 15), **ouvre(1)}),
                                (.6, {"anneau_0": (8, 0, 0), "anneau_0*": (1.2, .7, 1.1), "anneau_1*": (1.12, .8, 1.05), "cou": (72, 0, 0), "cou@": (0, -8, -12), "head": (-60, 0, 0), "head@": (0, 0, -2), **ouvre(.5), "bras_right": (20, 0, 60), "bras_left": (20, 0, -60)}, elan),
                                (.7, {"anneau_0": (6, 0, 0), "anneau_0*": (1.14, .78, 1.08), "anneau_1*": (1.08, .88, 1.03), "cou": (68, 0, 0), "cou@": (0, -7, -11), "head": (-56, 0, 0), **ouvre(.2), "bras_right": (16, 0, 50), "bras_left": (16, 0, -50)}, arret), (.86, {"cou": (20, 0, 0), "head": (-14, 0, 0)}), (1, {})], .59)
gonfle = {"cou": (-20, 0, 0), "cou*": 1.12, "head": (-12, 0, 0), "head*": 1.05, "anneau_0*": 1.05, "bras_right": (10, 0, 0), "bras_left": (10, 0, 0)}
crache = {"cou": (20, 0, 0), "cou*": .94, "head": (-14, 0, 0), "anneau_0@": (0, 0, 2), **ouvre(1.1), "bras_right": (-50, 0, 0), "bras_left": (-50, 0, 0)}
M._attaque("postillons", 2.4, [(0, {}), (.2, gonfle, arret), (.27, gonfle), (.33, crache, elan), (.42, {**gonfle, **ouvre(.3)}), (.5, crache, elan), (.59, {**gonfle, **ouvre(.3)}), (.67, crache, elan), (.8, {**crache, **ouvre(.4), "cou*": 1}, arret), (1, {})], (.33, .5, .67))


def avaler(t, T=3.8):
    """Elle gobe sa proie, qui traverse tout son corps, anneau après anneau, et ressort par la queue."""
    u = t / T
    cles = [(0, 0, 0, 0), (.12, -26, -10, .9), (.2, -30, -12, 1.4), (.27, 44, -30, 1.45), (.31, 34, -20, -.1), (.42, -18, -14, 0), (.6, 4, 0, .1), (.85, -8, -6, .9), (1, 0, 0, 0)]
    i = max(k for k in range(len(cles) - 1) if cles[k][0] <= u)
    a, b = cles[i], cles[i + 1]
    v = (u - a[0]) / (b[0] - a[0])
    v = elan(v) if a[0] == .2 else doux(v)
    c, h, o = (a[k] * (1 - v) + b[k] * v for k in (1, 2, 3))
    q = {"cou": (c, 0, 0), "head": (h, 0, 0), "cou@": (0, 0, -8 * max(0, c) / 44), **ouvre(o), "bras_right": (-c, 0, 0), "bras_left": (-c, 0, 0)}
    ou = (u - .33) / .49 * (NA + 1) - 1                                         # la bosse : -1 = le cou, puis chaque anneau
    g = lambda i: float(np.exp(-((ou - i) / .62) ** 2)) if u > .3 else 0
    q["cou*"] = 1 + .22 * g(-1)
    for i in range(NA):
        q[f"anneau_{i}*"] = (1 + .24 * g(i), 1 + .2 * g(i), 1 + .1 * g(i))
        q[f"anneau_{i}@"] = (0, 2.5 * g(i), 0)
    if u > .8:
        k = np.sin(np.pi * min(1, (u - .8) / .15))
        q["anneau_4*"], q["anneau_4"] = (1 + .3 * k, 1 + .3 * k, 1 + .5 * k), (-30 * k, 0, 0)
    return q


M.animation("avale", 3.8, avaler)
M.impacts["avale"] = [20, 62]


def secoue(t, T=2.):
    u = t / T
    k = np.sin(np.pi * np.clip(u / .62, 0, 1)) if u < .62 else 0
    s = np.sin(2 * np.pi * u * 7)
    e = np.exp(-((u - .66) / .07) ** 2)
    q = {"cou": (-16 * k + 10 * e, 12 * s * k, 0), "head": (-8 * k, 0, 14 * s * k), **ouvre(.9 * k + .6 * e), "bras_right": (-80 * k, 0, 30 * k), "bras_left": (-80 * k, 0, -30 * k)}
    for i in range(NA):
        w = np.sin(2 * np.pi * (u * 7 - .18 * i))
        q[f"anneau_{i}"] = (0, 5 * w * k, 8 * w * k)
        q[f"anneau_{i}*"] = (1 + .1 * k - .12 * e, 1 + .06 * k + .22 * e, 1 + .06 * k)
        q[f"anneau_{i}@"] = (0, 5 * e, 0)
    return q


M.animation("division", 2., secoue)
M.impacts["division"] = [26]


def mourir(t, T=4.4):
    """Les anneaux éclatent un par un, de la queue vers la tête. Il ne reste que le tube, qui monte en tournant."""
    u, q = t / T, {}
    spasme = np.sin(2 * np.pi * u * 9) * max(0, 1 - u / .6)
    for i in range(NA):
        d = .16 + .085 * (NA - 1 - i)
        g = np.clip((u - d) / .07, 0, 1)
        p = np.clip((u - d - .07) / .06, 0, 1)
        q[f"anneau_{i}*"] = tuple((1 + .32 * g) * (1 - p) + v * p for v in (1.7, .02, 1.7)) if p < 1 else (.001, .001, .001)
        q[f"anneau_{i}"] = (0, 6 * spasme, 5 * spasme)
        q[f"pattes_{i}*"] = 1 - .999 * p
    p = np.clip((u - .66) / .09, 0, 1)
    q["cou"] = (-30 * doux(min(1, u / .12)) + 76 * elan(np.clip((u - .5) / .16, 0, 1)), 10 * spasme, 0)
    q["cou@"] = (0, -14 * elan(np.clip((u - .5) / .16, 0, 1)), 0)
    q["cou*"] = q["head*"] = 1
    q["head"] = (-10 - 30 * np.clip((u - .5) / .16, 0, 1), 0, 14 * spasme)
    fond = tuple((1 + .3 * np.clip((u - .6) / .06, 0, 1)) * (1 - p) + v * p for v in (1.6, .02, 1.6)) if p < 1 else (.001, .001, .001)
    q["cou*"] = fond
    q.update(ouvre(1.2 * np.clip(u / .1, 0, 1)))
    k = np.clip((u - .7) / .25, 0, 1)
    f = 1 - np.clip((u - .96) / .04, 0, 1)
    q["coeur@"], q["coeur"], q["fx_tube*"] = (0, 14 * doux(k), 0), (0, 900 * k, 0), (1 + .8 * doux(k)) * f + .001
    return q


M.animation("death", 4.4, mourir, tenir=True)
M.enregistrer(SORTIE / "gluargantua.bbmodel")
