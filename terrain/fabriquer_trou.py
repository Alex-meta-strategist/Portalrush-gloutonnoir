"""Fabrique Gloutonnoir : la petite plaine de départ, le trou géant, la rampe qui descend, le lac, les boyaux, l'arène et le Goulot.

    python fabriquer_trou.py [--graine 11] [--sans-monde]

Écrit ../monde (jamais par-dessus un monde existant), ../images/plan.png et terrain-gloutonnoir.npz à côté du dépôt.
La surface est celle de son monde, bloc pour bloc (zone.npz : 90 sur 70 blocs autour du cristal rouge, devenu le centre du
trou). Il manquait un bout à l'ouest, au-delà de la falaise : il est prolongé.

De haut en bas :
    232  la plaine, la file d'attente et la Gueule       98  la Panse et son lac de suc
    205  le Gosier, avec sa rampe en spirale             26  le Fond, où attend le chef
     95  les Boyaux, un long tunnel qui tourne            8  la Sortie, sous le Goulot
"""
import argparse
import json
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage as ni
from scipy.interpolate import PchipInterpolator
from scipy.spatial import cKDTree

from monde import ecrire_monde

ICI = Path(__file__).resolve().parent.parent
N, NY, BASE, C = 170, 280, 232, 85
DECALE = 65                                                 # la surface de la zone est à 297 dans son monde
DEPART, SEUIL = (42, 1), BASE + 1                                            # en x et z ; le centre du trou est en 0 0. SEUIL : là où la rampe commence
SOL = ["cobblestone", "mossy_cobblestone", "grass_block", "moss_block"]
DESSOUS = ["smooth_basalt", "cobbled_deepslate", "deepslate", "tuff", "stone", "andesite"]
TONS = ["cyan_concrete", "cyan_wool", "light_blue_concrete", "light_blue_wool", "light_blue_wool", "light_blue_wool", "cyan_wool", "light_blue_wool"]     # du creux à l'éclat : la lumière des lampes les tire vers le turquoise
RAMPE = ["light_blue_concrete", "light_blue_wool", "light_blue_wool", "light_blue_wool", "light_blue_wool"]
# rayon du trou selon la hauteur
RAYONS = [(90, 32), (94, 38), (99, 43), (110, 47), (122, 46), (134, 40), (144, 34), (152, 30), (166, 28.5), (180, 30.5), (195, 28.5), (206, 29.5), (216, 28.5), (224, 26.5), (230, 25.5), (236, 26), (260, 28)]
PALIERS = [215, 193, 171, 149, 125]                          # hauteurs où la rampe s'élargit, à plat
CASCADE = np.radians(315)                                   # l'angle de la cascade, du côté du lac
PENTE = 3.2                                                 # blocs parcourus pour descendre d'un bloc
RIVE, EAU, FOND, SORTIE = 98, 97, 26, 8                      # dernier bloc plein sous les pieds, sauf EAU (surface)
COULEURS = {"air": (170, 205, 235), "grass_block": (112, 146, 72), "moss_block": (92, 113, 46), "dirt": (134, 96, 67), "mossy_cobblestone": (110, 121, 94), "cobblestone": (127, 127, 127), "stone": (125, 125, 125), "andesite": (136, 136, 137),
            "tuff": (108, 109, 102), "deepslate": (80, 80, 82), "cobbled_deepslate": (77, 77, 80), "smooth_basalt": (72, 72, 78), "light_blue_concrete": (36, 137, 199), "light_blue_wool": (58, 175, 217), "blue_ice": (116, 168, 253),
            "packed_ice": (141, 180, 250), "snow_block": (240, 250, 252), "white_wool": (225, 234, 238), "light_blue_stained_glass": (102, 163, 226), "white_stained_glass": (235, 245, 250), "blue_stained_glass": (60, 90, 200), "sea_lantern": (190, 225, 220),
            "water": (70, 190, 235), "slime_block": (110, 190, 90), "light_blue_carpet": (90, 200, 235), "bone_block": (228, 224, 200), "calcite": (223, 224, 220), "azalea_leaves": (112, 148, 50), "oak_wood": (110, 86, 52), "oak_log": (110, 86, 52),
            "oak_fence": (160, 130, 80), "stripped_oak_log": (178, 145, 86), "oak_planks": (162, 131, 79), "diamond_block": (98, 237, 228), "warped_wart_block": (22, 119, 121), "cyan_concrete": (21, 119, 136), "cyan_wool": (21, 138, 145), "prismarine_bricks": (99, 171, 158), "cyan_stained_glass": (96, 205, 210), "cyan_carpet": (21, 150, 155), "red_stained_glass": (220, 60, 60), "purple_stained_glass": (150, 60, 190), "pearlescent_froglight": (250, 226, 242), "rooted_dirt": (144, 103, 76), "dead_brain_coral_block": (124, 117, 114), "smooth_quartz": (236, 230, 223), "rusty": (150, 90, 60)}
pas = lambda x: np.clip(x, 0, 1) ** 2 * (3 - 2 * np.clip(x, 0, 1))


def bruit(forme, echelle, graine, octaves=2):
    """Bruit doux, de moyenne 0 et d'écart 1. Une courbe par axe, l'un après l'autre : rapide même en 3D."""
    r, out = np.random.default_rng(graine), np.zeros(forme, np.float32)
    for o in range(octaves):
        e = echelle / 2 ** o
        g = r.standard_normal([int(n / e) + 5 for n in forme]).astype(np.float32)
        for n in forme:                                     # chaque passage traite le premier axe et le range en dernier
            t = np.arange(n) / e + 1
            i, u = t.astype(int), t % 1
            P = np.zeros((n, g.shape[0]), np.float32)
            for k, w in enumerate(((1 - u) ** 3 / 6, (3 * u ** 3 - 6 * u * u + 4) / 6, (-3 * u ** 3 + 3 * u * u + 3 * u + 1) / 6, u ** 3 / 6)):
                P[np.arange(n), i - 1 + k] = w
            g = np.tensordot(g, P, axes=(0, 1))
        out += g * .5 ** o
    return (out - out.mean()) / out.std()


def contour(g):
    """Bord irrégulier de l'île, d'un seul tenant : la zone de la capture, sans l'à-pic du sud."""
    c = np.arange(N) - C + .5
    Z, X = np.meshgrid(c, c, indexing="ij")
    m = 1 - (np.abs((X - 1) / 45.5) ** 2.7 + np.abs((Z + 1.5) / 34.5) ** 2.7) ** (1 / 2.7) + .05 * bruit((N, N), 34, g + 1, 1) + .03 * bruit((N, N), 14, g + 2) > 0
    m |= np.hypot(X, Z) < 31
    return ni.binary_fill_holes(ni.gaussian_filter(m.astype(float), 1.5) > .5)


def surface(m, g):
    """Le vrai sol de la zone, prolongé là où il n'y en a pas (hauteurs, blocs, et ce qui dépasse du sol)."""
    K = np.load(ICI / "terrain/zone.npz")
    B, noms = K["volume"], [str(b) for b in K["noms"]]
    cristal = np.isin(B, [i for i, b in enumerate(noms) if "glass" in b or "froglight" in b])
    plein = (B > 0) & ~cristal
    ok = plein[:8].any(0)
    haut = B.shape[0] - 1 - np.argmax(plein[::-1], 0) + int(K["y0"]) - DECALE
    ok &= haut > BASE - 7
    H, V = np.zeros((N, N)), np.zeros((N, N), bool)
    iz, ix = slice(C + int(K["z0"]), C + int(K["z0"]) + B.shape[1]), slice(C + int(K["x0"]), C + int(K["x0"]) + B.shape[2])
    H[iz, ix], V[iz, ix] = np.where(ok, haut, 0), ok
    _, (pz, px) = ni.distance_transform_edt(~V, return_indices=True)            # au-delà : la hauteur la plus proche, adoucie
    P = H[pz, px]
    d = ni.distance_transform_edt(~V)
    P = np.where(V, H, ni.gaussian_filter(P, 5) + 1.1 * bruit((N, N), 22, g + 3) * np.clip(d / 8, 0, 1))
    return np.where(m, np.round(P).astype(int), 0), V, (B, noms, cristal, iz, ix, int(K["y0"]) - DECALE)


# ============================================================ la rampe et les boyaux, en lignes
R_DE = PchipInterpolator(*zip(*RAYONS))


def spirale():
    """La rampe : angle total parcouru, hauteur et largeur, du bord de la Gueule jusqu'à la rive du lac."""
    a, y, L, plat = 0., float(SEUIL), [], 0.
    restants = list(PALIERS)
    ds = .25
    while y > RIVE + .02:
        r = float(R_DE(y)) - 3.6
        if restants and y <= restants[0] and plat <= 0:
            plat, _ = 14., restants.pop(0)
        if plat > 0:
            plat -= ds
        else:
            y -= ds / PENTE
        L.append((a, y, plat > 0))
        a += ds / r
    A = np.array(L, float)
    large = 6.4 + 4.6 * np.clip(ni.gaussian_filter1d(A[:, 2], 14) * 1.25, 0, 1)
    return A[:, 0], A[:, 1], large


def boyau(angle):
    """Ligne centrale du tunnel : sort de la Panse, contourne le ventre par l'extérieur, passe dessous et entre dans le Fond."""
    t = np.linspace(0, 1, 900)
    r = PchipInterpolator([0, .05, .12, .36, .62, .88, 1], [36, 45, 55, 57, 42, 39, 22])(t)
    r = r + 4 * np.sin(t * 30) * pas((t - .12) / .08) * pas((.86 - t) / .08)
    y = PchipInterpolator([0, .07, .94, 1], [RIVE + 4, RIVE + 4, FOND + 4, FOND + 4])(t) + 1.2 * np.sin(t * 23) * pas((t - .1) / .1) * pas((.9 - t) / .1)
    a = angle + np.radians(300) * t
    return np.stack([r * np.cos(a), y, r * np.sin(a)], 1)


# ============================================================ le volume
def fabriquer(g):
    noms = list(dict.fromkeys(["air", *COULEURS]))[:-1]
    I, r = {b: i for i, b in enumerate(noms)}, np.random.default_rng(g)
    m = contour(g)
    d = ni.distance_transform_edt(np.pad(m, 1))[1:-1, 1:-1]
    c = np.arange(N) - C
    Z, X = np.meshgrid(c, c, indexing="ij")
    Q = np.hypot(X + .5, Z + .5).astype(np.float32)                      # distance à l'axe du trou
    T = np.arctan2(Z + .5, X + .5)                                       # angle, 90° = sud, vers le départ
    # ---- la plaine
    haut, vrai, zone = surface(m, g)
    ep = 6 + (13 * (1 - np.exp(-d / 4)) + 20 * (1 - np.exp(-np.clip(d - 5, 0, None) / 20))) * (1 + np.clip(.25 * bruit((N, N), 22, g + 6), -.4, .4)) + 6 * (1 - np.abs(bruit((N, N), 15, g + 7))) * np.clip(d / 12, 0, 1)
    bas = np.round(BASE - ep).astype(int)
    Y = np.arange(NY, dtype=np.float32)[:, None, None]
    solide = (Y <= haut) & (Y >= bas) & m
    # ---- le creux
    onde = bruit((NY, N, N), 19, g + 8)
    ys = np.clip(np.arange(NY), RAYONS[0][0], 259)
    Rl = R_DE(ys).astype(np.float32)[:, None, None]                            # rayon lisse à chaque hauteur
    bourrelets = 1.5 * np.sin(2 * np.pi * Y / 10.5 + 1.2 * np.sin(2 * T)) * pas((Y - 146) / 8) * pas((214 - Y) / 8)
    R = Rl + 1.7 * onde * pas((236 - Y) / 14) + bourrelets
    creux = (Q < R) & (Y > 92)
    A, Yr, W = spirale()
    boite = slice(4, 118)
    ligne = boyau(A[-1] + np.radians(200))
    P = np.stack(np.meshgrid(np.arange(boite.start, boite.stop), c + .5, c + .5, indexing="ij"), -1).astype(np.float32)
    proche = (Q > 14) & (Q < 76)                                               # le tunnel n'est jamais ailleurs
    dt = np.full(P.shape[:3], 99, np.float32)
    k = np.broadcast_to(proche, dt.shape)
    dist, idx = cKDTree(ligne[:, [1, 2, 0]]).query(P[k], distance_upper_bound=12, workers=2)
    dt[k] = np.minimum(dist, 99)
    plancher = np.full(dt.shape, 0, np.float32)
    plancher[k] = np.where(idx < len(ligne), ligne[np.minimum(idx, len(ligne) - 1), 1] - 4, 999)
    Yb = Y[boite]
    ob = onde[boite]
    tube = (dt < 5.6 + .7 * ob) & (Yb > np.round(plancher))
    dome = np.hypot(Q / 27, np.clip(Yb - FOND, 0, None) / 24) < 1 + .035 * ob
    fond = dome & (Yb > FOND)
    sortie = (np.hypot(Q / 10, np.clip(Yb - SORTIE, 0, None) / 9) < 1 + .04 * ob) & (Yb > SORTIE)
    porche = (np.abs(X + .5) < 5) & (Z + .5 < 0) & (Q < 34) & (Yb > SORTIE) & (np.hypot((X + .5) / 5, (Yb - SORTIE - 2) / 6) < 1)
    goulot = (Q < 1.8) & (Yb > SORTIE + 4) & (Yb <= FOND)
    # ---- la chair autour du creux : ventre, tige, tunnel, bulbe du bas
    gros = bruit((NY, N, N), 34, g + 21)                                       # dehors, la roche est cabossée et pend en stalactites
    rude = 3.2 * np.abs(gros) + 1.8 * np.abs(onde) - 1.5
    chair = (Q < Rl + 7.5 + rude - 5 * pas((Y - 206) / 20)) & (Y >= 92) & (Y <= np.where(m, haut, BASE - 9 + 2 * onde))
    ventre = np.hypot(Q / 50, (Y - 96) / 16) < 1 + .03 * rude
    chair |= ventre & (Y < 96)
    chair |= (Q < 12 + 24 * np.clip((Y - 64) / 22, 0, 1) ** 2 + 16 * np.clip((60 - Y) / 14, 0, 1) ** 2 + rude) & (Y > 44) & (Y < 88)
    b = chair[boite]
    b |= dt < 9.6 + .7 * rude[boite]
    b |= np.hypot(Q / 35, (Yb - 30) / np.where(Yb > 30, 30, 17)) < 1 + .035 * rude[boite]
    b |= np.hypot(Q / 18, (Yb - 11) / 13) < 1 + .06 * ob
    b |= (np.abs(X + .5) < 7) & (Z + .5 < 0) & (Q < 24) & (Yb > 4) & (Yb <= SORTIE + 8)      # le balcon de la sortie
    pend = np.clip(bruit((N, N), 5, g + 22, 1) - 1.15, 0, 2) * 17                 # stalactites : longues, pointues, rares
    bout = np.where(chair.any(0), np.argmax(chair, 0), 999)
    chair |= (Y < bout) & (Y >= bout - pend) & (bout < 200) & (Y > 3) & ((Q > 20) | (Y > 30))
    solide |= chair
    creux[boite] |= tube | fond | sortie | porche | goulot
    # ---- la rampe : un rebord accroché à la paroi
    rampe, libre, bord = np.zeros_like(creux), np.zeros_like(creux), np.zeros((NY, N, N), bool)
    tour = T % (2 * np.pi)
    lisse = bruit((N, N), 7, g + 9, 1)
    for k in range(int(A[-1] // (2 * np.pi)) + 1):
        a = tour + 2 * np.pi * k
        ok = a <= A[-1]
        yr, w = np.round(np.interp(a, A, Yr) - .001), np.interp(a, A, W)
        interieur = Rl - w
        dedans = ok & (Q > interieur) & (Q < Rl + 3)
        rampe |= dedans & (Y <= yr) & (Y > yr - 3 - (Q - interieur) * .85)
        libre |= dedans & (Q < Rl - .4) & (Y > yr) & (Y <= yr + 5)
        bord |= ok & (Q > interieur) & (Q < interieur + 1.15) & (Y == yr + 1) & (lisse > -.75)
    # ---- la rive et le lit du lac
    q = Q + 2.2 * bruit((N, N), 13, g + 10)
    lit = np.where(q > 36, RIVE, np.where(q > 31, RIVE - 1, RIVE - 1 - np.clip((31 - q) * .5, 1, 4.6)))
    for a, rr, t in ((40, 17, 5), (165, 19, 6), (255, 16, 4.5)):           # trois îlots
        e = np.hypot(X + .5 - rr * np.cos(np.radians(a)), Z + .5 - rr * np.sin(np.radians(a))) + .8 * bruit((N, N), 9, g + 11, 1)
        lit = np.maximum(lit, np.where(e < t, RIVE + (e < t * .55), RIVE - 1 - (e - t) * .8))
    lit = np.round(lit).astype(int)
    socle = (Y <= lit) & (Y > 84) & (Q < R + 2) & (Y < 104)
    creux = (creux | libre) & ~rampe & ~socle
    solide = (solide | rampe | socle | bord) & ~(creux & ~bord)
    eau = creux & (Y <= EAU) & (Y > 92) & (Q < 45) & ~solide
    if (tube & (Yb < 96) & (Q < 45) & (Yb > 88)).any():
        eau[boite] &= ~tube
    creux &= ~solide
    # ============================================================ les couleurs
    V = np.zeros((NY, N, N), np.uint16)
    q = np.clip(((bruit((NY, N, N), 34, g + 12) + (Y - 120) * .006 + 1.6) / 3.2 * len(DESSOUS) + r.uniform(-.28, .28, V.shape)).astype(int), 0, len(DESSOUS) - 1)
    V[solide] = np.array([I[b] for b in DESSOUS])[q][solide]
    terre = solide & (haut - Y <= 3) & (Y <= haut) & ~rampe
    V[terre] = I["dirt"]
    marche = haut > ni.minimum_filter(np.where(m, haut, 999), footprint=np.array([[0, 1, 0], [1, 1, 1], [0, 1, 0]]))
    veines = np.minimum(np.abs(bruit((N, N), 25, g + 13, 1)), 1.3 * np.abs(bruit((N, N), 20, g + 14, 1))) + r.normal(0, .022, (N, N))
    sol = np.array([I[b] for b in SOL])[np.digitize(veines, [.09, .19, .92])]
    sol = np.where(marche & (sol == I["grass_block"]) & (bruit((N, N), 9, g + 16) > -.35), I["moss_block"], sol)
    zi, xi = np.indices((N, N))
    k = solide[haut, zi, xi] & m & ~rampe[haut, zi, xi]
    V[haut, zi, xi] = np.where(k, sol, V[haut, zi, xi])
    B, nz, cristal, iz, ix, y0 = zone                                          # par-dessus, les vrais blocs de la zone
    vers = np.array([I.setdefault(b, len(I)) for b in nz])
    noms += [b for b in I if b not in noms]
    yy = np.arange(y0, y0 + B.shape[0])[:, None, None]
    vers[[i for i, b in enumerate(nz) if "wool" in b]] = I["dirt"]
    k = (B > 0) & ~cristal & vrai[iz, ix] & m[iz, ix] & (yy > haut[iz, ix] - 6) & solide[y0:y0 + B.shape[0], iz, ix]
    V[y0:y0 + B.shape[0], iz, ix][k] = vers[B][k]
    lac = (V[BASE - 1] == I["water"]) & m                                        # le lac ne doit pas se vider dans le vide
    berge = lac & ((d < 3.2) | (Q < 28.5))
    for y in range(BASE - 11, BASE):
        V[y][berge & solide[y]] = I["dirt"]
    haut = np.where(berge, BASE, haut)
    solide[BASE][berge] = True
    V[BASE][berge] = np.where(bruit((N, N), 5, g + 20, 1)[berge] > 0, I["grass_block"], I["mossy_cobblestone"])
    V[(np.arange(NY)[:, None, None] < BASE - 12) & (V == I["water"])] = I["stone"]
    k = cristal & (np.arange(B.shape[2])[None, None] + ix.start - C > -20)       # le cristal reste suspendu au-dessus du trou : c'est l'appât
    M_cristal = np.zeros_like(V, dtype=bool)
    M_cristal[y0:y0 + B.shape[0], iz, ix] = k
    V[y0:y0 + B.shape[0], iz, ix][k] = vers[B][k]
    # la peau de slime : trois blocs autour du creux, qui déborde sur l'herbe en langues
    air = creux | eau
    air[BASE + 6:] = False
    lac = V == I["water"]
    peau = ni.binary_dilation(air & (Y < BASE + 5) & (Q < 76), iterations=3) & solide & ~lac
    baveux = Q < 28.4 + 2.6 * bruit((N, N), 9, g + 17)
    peau &= (Y < BASE - 2.5) | baveux
    peau |= solide & baveux & (Y >= haut) & (Y <= haut + 1) & (Q < 40)
    ton = .5 + .2 * onde + .16 * bruit((NY, N, N), 6, g + 18, 1) + .12 * np.sin(2 * np.pi * Y / 10.5 + 1.2 * np.sin(2 * T)) + r.normal(0, .045, V.shape).astype(np.float32)
    ib = np.array([I[b] for b in TONS])
    V[peau] = ib[np.clip((ton * len(TONS)).astype(int), 0, len(TONS) - 1)][peau]
    dessus = solide & ~np.roll(solide, -1, 0) & peau                           # là où l'on marche : jamais de glace qui glisse
    ir = np.array([I[b] for b in RAMPE])
    V[dessus] = ir[np.clip((ton * len(RAMPE) - .1).astype(int), 0, len(RAMPE) - 1)][dessus]
    V[bord & solide] = I["light_blue_wool"]
    # traînées bleues sur la pierre, dehors
    dehors = solide & ~peau & (Y < 222) & ni.binary_dilation(~solide & ~air, iterations=1)
    coule = bruit((NY // 7 + 1, N, N), 6, g + 19, 1).repeat(7, 0)[:NY] > 1.3
    V[dehors & coule] = I["cyan_wool"]
    V[eau] = I["water"]
    return dict(V=V, noms=noms, I=I, m=m, d=d, haut=haut, X=X, Z=Z, Q=Q, T=T, creux=creux, eau=eau, solide=solide, peau=peau, libre=libre, rampe=rampe, A=A, Yr=Yr, W=W, ligne=ligne, lit=lit, cristal=M_cristal, r=r, g=g, Rl=Rl[:, 0, 0], reserve=libre.copy())


# ============================================================ le décor
def orner(M):
    V, I, r, Q, creux = M["V"], M["I"], M["r"], M["Q"], M["creux"]
    haut, X, Z, T = M["haut"], M["X"], M["Z"], M["T"]
    reserve = M["reserve"]                                                     # la place de la rampe : rien ne doit la boucher
    ligne = M["ligne"]
    # ---- glandes lumineuses dans les parois
    S = V > 0
    paroi = M["peau"] & S & ni.binary_dilation(creux & (np.arange(NY)[:, None, None] < BASE - 4), iterations=1)
    paroi &= ~(S & ~np.roll(S, -1, 0))                                         # pas dans le sol
    pts = np.argwhere(paroi)
    pris = []
    for y, z, x in pts[r.permutation(len(pts))[:9000]]:
        if len(pris) >= 300:
            break
        if all((y - a) ** 2 + (z - b) ** 2 + (x - c) ** 2 > 81 for a, b, c in pris):
            pris.append((y, z, x))
    for y, z, x in pris:
        t = r.choice([1.5, 1.9, 2.5], p=[.35, .4, .25])
        k = int(t + 1)
        for a, b, c in np.ndindex(2 * k + 1, 2 * k + 1, 2 * k + 1):
            u, v, w = y + a - k, z + b - k, x + c - k
            e = np.sqrt((a - k) ** 2 + (b - k) ** 2 + (c - k) ** 2)
            if e <= t and 0 < u < NY and (S[u, v, w] or (creux[u, v, w] and not reserve[u, v, w])):
                V[u, v, w] = I["sea_lantern"] if e < t - 1.1 else I["cyan_stained_glass"]
    verre = np.isin(V, [I["cyan_stained_glass"], I["sea_lantern"]])                # jamais de terre ni de pierre derrière le verre
    derriere = ni.binary_dilation(verre, iterations=1) & (V > 0) & ~verre & ~M["peau"] & (V != I["water"])
    V[derriere] = I["light_blue_concrete"]
    # ---- lueurs dans le sol : une lampe sous un verre
    S = (V > 0) & (V != I["water"])
    for y, z, x in (lambda q: q[r.permutation(len(q))[:460]])(np.argwhere(S & ~np.roll(S, -1, 0) & M["peau"] & (np.arange(NY)[:, None, None] < BASE - 8))):
        V[y, z, x], V[y - 1, z, x] = I["cyan_stained_glass"], I["sea_lantern"]
    # ---- gouttes qui pendent
    dessous = creux & np.roll(S, 1, 0) * 0 | (creux & np.concatenate([S[1:], S[:1]]))
    q = np.argwhere(dessous & (Q < 76) & (np.arange(NY)[:, None, None] < 215))
    for y, z, x in q[r.random(len(q)) < .035]:
        L = int(r.integers(1, 10) if y > 60 or Q[z, x] < 26 else r.integers(1, 3))
        for k in range(L):
            if y - k < 3 or not creux[y - k, z, x] or V[y - k, z, x] or reserve[y - k, z, x] or any(V[max(0, y - k - 4):y - k, z, x] > 0):
                break
            V[y - k, z, x] = I["cyan_wool"] if k < L * .3 else I["light_blue_concrete"] if k < L * .5 else I["cyan_stained_glass"]
    # ---- fils de bave tendus en travers du Gosier
    for i in range(5):
        y0, a = 160 + 10 * i + r.uniform(-3, 3), 2.4 * i + r.uniform(-.3, .3)
        b = a + r.choice([-1, 1]) * r.uniform(1.7, 2.3)                        # des cordes sur les côtés : le milieu reste libre pour sauter
        R0 = float(R_DE(y0))
        p, f = np.array([R0 * np.cos(a), y0, R0 * np.sin(a)]), np.array([R0 * np.cos(b), y0 + r.uniform(-8, 8), R0 * np.sin(b)])
        for t in np.linspace(0, 1, 400):
            c = p * (1 - t) + f * t - np.array([0, 7 * 4 * t * (1 - t), 0])
            e = 1.9 - 2.4 * t * (1 - t) * 2
            for u, v, w in np.ndindex(5, 5, 5):
                y, z, x = int(c[1]) + u - 2, int(c[2] + C) + v - 2, int(c[0] + C) + w - 2
                if np.hypot(np.hypot(y - c[1] + .5, z + .5 - c[2] - C), x + .5 - c[0] - C) < max(e, .8) and creux[y, z, x] and not reserve[y, z, x] and not V[y, z, x]:
                    V[y, z, x] = I["cyan_stained_glass"] if (x + y + z) % 5 else I["light_blue_concrete"]
    # ---- coussins qui rebondissent sur le lac : du slime sous un tapis bleu
    coussins = [(0, 0, 4.7)] + [(rr * np.cos(np.radians(a)), rr * np.sin(np.radians(a)), t) for a, rr, t in ((0, 11, 2.3), (100, 13, 2.6), (210, 13, 2.3), (5, 25, 2.6), (75, 26, 2.4), (120, 26, 2.6), (210, 26, 2.4), (285, 25, 2.4))]
    for cx, cz, t in coussins:
        e = np.hypot(X + .5 - cx, Z + .5 - cz)
        k = (e < t) & (M["lit"] < EAU)
        V[EAU][k], V[EAU + 1][k] = I["slime_block"], I["cyan_carpet"]
        V[EAU - 1][k], V[EAU - 2][k] = I["light_blue_wool"], I["cyan_stained_glass"]
    M["coussins"] = coussins
    # ---- les dents, tout autour de la Gueule
    for a in np.arange(17, 360, 17.):
        a = np.radians(a + r.uniform(-3, 3))
        if min(a, 2 * np.pi - a) < .24 or abs(a - CASCADE) < .2:
            continue
        L, t, R0 = r.uniform(11, 18), r.uniform(2.4, 3.5), 30
        x0, z0 = R0 * np.cos(a), R0 * np.sin(a)
        y0 = haut[int(z0 + C), int(x0 + C)] - 4
        pen = np.array([-np.cos(a) * .42, 1, -np.sin(a) * .42]) / np.hypot(1, .42)
        yy, zz, xx = np.meshgrid(np.arange(y0 - 2, y0 + 24), np.arange(int(z0 + C) - 10, int(z0 + C) + 10), np.arange(int(x0 + C) - 10, int(x0 + C) + 10), indexing="ij")
        rel = np.stack([xx + .5 - C - x0, yy + .5 - y0, zz + .5 - C - z0], -1)
        s = rel @ pen
        e = np.linalg.norm(rel - s[..., None] * pen, axis=-1)
        dent = (s > -3) & (s < L) & (e < t * (1 - np.clip(s / L, 0, 1) ** 1.5) + .25) & ~reserve[yy, zz, xx]
        base = s < 4 + r.uniform(0, 2) + (xx + zz) % 3
        V[yy[dent], zz[dent], xx[dent]] = np.where(base[dent], np.where(r.random(dent.sum()) < .6, I["cyan_wool"], I["light_blue_wool"]), np.where(s[dent] > L * .72, I["snow_block"], np.where(r.random(dent.sum()) < .8, I["calcite"], I["bone_block"])))
    # ---- la cascade : une langue creusée en gouttière laisse le lac de la plaine se vider dans le trou, sans fin
    u, o = X * np.cos(CASCADE) + Z * np.sin(CASCADE), -X * np.sin(CASCADE) + Z * np.cos(CASCADE)
    lac = BASE - 1                                                             # hauteur de l'eau
    langue = (np.abs(o) < 3.4 - np.clip(19 - u, 0, 9) * .25) & (u > 12.5) & (u < 33)
    fil = (np.abs(o) < 1.3) & (u > 14)  & (u < 33)
    trou = fil & (u < 16.6)
    for y, k in ((lac - 2, langue & (np.abs(o) < 1.6) & (u > 17)), (lac - 1, langue), (lac, langue & ~fil)):
        V[y][k] = np.where((X + Z)[k] % 3 == 0, I["light_blue_wool"], I["cyan_wool"])
    V[lac][fil] = I["water"]
    V[lac + 1][langue & ~fil & (u < 26)] = I["cyan_wool"]
    V[lac + 1:lac + 5][:, fil] = 0
    chute = nouveau(M, "water[level=8]")
    for y in range(EAU + 1, lac):
        V[y][trou] = chute
    M["cascade"] = trou
    enterre = (V[1:] > 0) & (V[:-1] == I["grass_block"])
    V[:-1][enterre] = I["dirt"]
    entree(M)
    portail(M)
    ambiance(M)


def ambiance(M):
    """Des blocs de lumière invisibles tout près des parois : le slime luit.

    En jeu, une lumière faible tire vers le jaune et verdit le bleu. À partir de 13 sur 15, le turquoise reste turquoise :
    d'où des lampes serrées, à deux blocs des murs et des sols, et plus espacées dans les recoins du haut."""
    V, r = M["V"], M["r"]
    lampe = nouveau(M, "light[level=15]")
    haut = 226
    vide = (V[:haut] == 0) & M["creux"][:haut]
    plein = (V[:haut] > 0) & (V[:haut] != M["I"]["water"])
    pres = ni.binary_dilation(plein, iterations=2) & ~ni.binary_dilation(plein, iterations=1) & vide
    pts = np.argwhere(pres)
    pts = pts[r.permutation(len(pts))]
    maille = (pts + r.integers(0, 4, 3)) // 4                                   # une lampe par cube de quatre blocs de côté
    _, un = np.unique(maille, axis=0, return_index=True)
    y, z, x = pts[un].T
    V[y, z, x] = lampe
    print("lampes invisibles :", len(un))


def nouveau(M, nom):
    """Indice d'un bloc avec ses propriétés, ajouté à la liste au besoin."""
    if nom not in M["I"]:
        M["I"][nom] = len(M["noms"])
        M["noms"].append(nom)
    return M["I"][nom]


def entree(M):
    """La file d'attente en zigzag, l'arche et deux tentes."""
    V, I, h, r = M["V"], M["I"], M["haut"], M["r"]
    poteaux = set()
    for i, x in enumerate((38, 35, 32)):                                       # rangées ouvertes d'un côté, puis de l'autre
        poteaux |= {(x, z) for z in (range(-6, 4) if i % 2 else range(-3, 7))}
    for z in (-6, 6):
        poteaux |= {(x, z) for x in range(32, 39)}
    sol = {(x, z): int(h[z + C, x + C]) for x, z in poteaux}
    for x, z in poteaux:
        v = [f"{n}=true" for n, a, b in (("east", 1, 0), ("north", 0, -1), ("south", 0, 1), ("west", -1, 0)) if sol.get((x + a, z + b)) == sol[x, z]]
        V[sol[x, z] + 1, z + C, x + C] = nouveau(M, "oak_fence" + (f"[{','.join(v)}]" if v else ""))
    y = SEUIL + 1
    for z in (-6, 5):                                                          # l'arche
        V[y - 2:y + 7, z + C:z + C + 2, 28 + C:30 + C] = nouveau(M, "oak_log[axis=y]")
    V[y + 6:y + 8, C - 8:C + 9, 28 + C:30 + C] = nouveau(M, "oak_log[axis=z]")
    V[y + 8, C - 9:C + 10, 28 + C:30 + C] = I["oak_planks"]
    for z in range(-3, 5):                                                     # la bave coule de l'arche
        for k in range(int(r.integers(0, 3))):
            V[y + 5 - k, z + C, 28 + C] = I["cyan_stained_glass"]
    M["tentes"] = [(37, 19, 1), (-37, -7, 1)]
    for (cx, cz, s), laine in zip(M["tentes"], ("light_blue_wool", "cyan_wool")):                # ouvertes vers l'est
        y = int(np.median(h[cz + C - 3:cz + C + 4, cx + C - 3:cx + C + 4])) + 1
        V[y - 3:y, cz + C - 4:cz + C + 5, cx + C - 4:cx + C + 5] = np.where(V[y - 3:y, cz + C - 4:cz + C + 5, cx + C - 4:cx + C + 5] == 0, I["dirt"], V[y - 3:y, cz + C - 4:cz + C + 5, cx + C - 4:cx + C + 5])
        V[y - 1, cz + C - 3:cz + C + 4, cx + C - 3:cx + C + 4] = I["grass_block"]
        V[y:y + 7, cz + C - 4:cz + C + 5, cx + C - 4:cx + C + 5] = 0
        for k in range(4):
            for a in range(-4, 4):
                for b in (-1, 1):
                    V[y + k, cz + b * (3 - k) + C, cx + a + C] = I["white_wool" if (a + 4) % 3 == 2 else laine]
            for b in range(k - 2, 3 - k):
                V[y + k, cz + b + C, cx - 4 + C] = I["white_wool"]
        M.setdefault("sols", []).append((cx, y, cz))


def portail(M):
    """L'anneau de la Sortie : ce que personne n'a jamais atteint."""
    V, I = M["V"], M["I"]
    z = -13
    for x in range(-6, 6):
        for y in range(SORTIE - 1, SORTIE + 12):
            e = np.hypot(x + .5, y + .5 - (SORTIE + 4.4))
            if 3.4 < e <= 5.1:
                V[y, z + C, x + C] = I["sea_lantern"] if (x + y) % 4 == 0 else I["light_blue_concrete"] if e < 4.4 else I["light_blue_wool"]
            elif e <= 3.4 and y > SORTIE:
                V[y, z + C, x + C] = 0
    V[SORTIE, z + C - 9:z + C + 14, C - 3:C + 3] = I["light_blue_wool"]
    M["portail"] = (0, SORTIE + 1, z)
    libre = np.isin(V, [I[b] for b in ("cyan_stained_glass", "light_blue_wool", "light_blue_concrete", "cyan_wool")])     # ni goutte ni verre dans le couloir, ni autour du Goulot
    k = np.zeros_like(V, bool)
    k[SORTIE + 1:SORTIE + 8, z + C - 9:z + C, C - 4:C + 4] = True
    k[SORTIE + 1:SORTIE + 8, z + C + 1:z + C + 10, C - 4:C + 4] = True
    k[FOND + 1:FOND + 13] |= M["Q"] < 16
    V[k & libre & M["creux"]] = 0
    b = V[FOND - 1:FOND + 1, C - 2:C + 2, C - 2:C + 2]                # le bouchon
    k = M["Q"][C - 2:C + 2, C - 2:C + 2] < 1.8
    b[:, k] = I["light_blue_concrete"]
    anneau = (M["Q"] >= 1.8) & (M["Q"] < 4.2)
    V[FOND][anneau] = I["light_blue_wool"]
    V[FOND][(M["Q"] >= 4.2) & (M["Q"] < 5.4)] = I["cyan_concrete"]
    for rayon, n in ((9.5, 10), (17, 18)):                                     # des lampes sous le verre, en rond autour de l'arène
        for a in np.arange(n) * 2 * np.pi / n:
            i, j = int(np.floor(rayon * np.sin(a))) + C, int(np.floor(rayon * np.cos(a))) + C
            V[FOND, i, j], V[FOND - 1, i, j] = I["cyan_stained_glass"], I["sea_lantern"]


# ============================================================ les images
def plan(M, chemin):
    """À gauche l'île vue de dessus, à droite l'île coupée en deux par le milieu."""
    V, noms = M["V"], M["noms"]
    P = np.array([COULEURS.get(n.split("[")[0], (150, 120, 70)) for n in noms], float)
    lampes = [i for i, b in enumerate(noms) if b.startswith("light[")]
    V = np.where(np.isin(V, lampes), 0, V)
    B = np.where(M["cristal"], 0, V)
    dessus = NY - 1 - np.argmax((B > 0)[::-1], 0)
    im = P[np.take_along_axis(B, dessus[None], 0)[0]] * (np.clip(1 + .07 * (dessus - np.roll(dessus, 1, 0)), .6, 1.3) * np.clip(.55 + .45 * (dessus - 90) / 140, .5, 1))[..., None]
    im[~(B > 0).any(0)] = P[0]
    A = V[::-1, :C + 1][:, ::-1]                                               # la moitié nord, vue du sud
    loin = np.argmax(A > 0, 1)
    c = np.take_along_axis(A, loin[:, None], 1)[:, 0]
    q = P[c] * np.where(loin == 0, 1, np.clip(.9 - loin / 110, .35, 1))[..., None]
    q[c == 0] = P[0]
    H = np.full((NY, N, 3), P[0])
    H[:N] = im
    Image.fromarray(np.clip(np.concatenate([H, q], 1), 0, 255).astype(np.uint8)).resize((N * 2 * 4, NY * 4), Image.NEAREST).save(chemin)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=11)
    p.add_argument("--sans-monde", action="store_true", help="seulement l'image et terrain-gloutonnoir.npz, pour régler")
    a = p.parse_args()
    M = fabriquer(a.graine)
    orner(M)
    (ICI / "images").mkdir(exist_ok=True)
    plan(M, ICI / "images/plan.png")
    np.savez_compressed(ICI.parent / "terrain-gloutonnoir.npz", volume=M["V"], noms=np.array(M["noms"]), terre=M["m"], haut=M["haut"], coin=np.array([-C, 0, -C]), ligne=M["ligne"], angles=M["A"], hauteurs=M["Yr"], largeurs=M["W"], rayons=M["Rl"], reserve=M["reserve"], tentes=np.array(M["sols"]), cascade=M["cascade"], lit=M["lit"])
    (x, z) = DEPART
    y = int(M["haut"][z + C, x + C]) + 1
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["depart"] = {"x": x, "y": y, "z": z, "yaw": 90}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    V = M["V"]
    print("départ", y, "; blocs", int((V > 0).sum()), "; de", int(np.nonzero((V > 0).any((1, 2)))[0].min()), "à", int(np.nonzero((V > 0).any((1, 2)))[0].max()), "; tours de rampe", round(M["A"][-1] / 2 / np.pi, 2), "; tunnel", int(np.linalg.norm(np.diff(M["ligne"], axis=0), axis=1).sum()), "blocs")
    if not a.sans_monde:
        ecrire_monde(V, M["noms"], ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", fiche["nom"], (x, y, z, 90), (-C, 0, -C), biome="minecraft:warm_ocean")
