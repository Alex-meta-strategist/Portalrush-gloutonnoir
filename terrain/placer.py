"""Pose les monstres, les coffres, les panneaux et les coincés, puis remplit ile.json et la fonction de décor.

    python placer.py        (après fabriquer_trou.py, avant generer_ile.py)

Une place n'est retenue que si l'on peut y aller à pied depuis le départ. Les monstres sont rangés le long de la descente :
la distance se compte en pas depuis le départ, un peu comme une ligne de métro.
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

from fabriquer_trou import C, FOND, N, RIVE, SORTIE

ICI = Path(__file__).resolve().parent.parent
T = np.load(ICI.parent / "terrain-gloutonnoir.npz")
V, noms, haut = T["volume"], [str(b) for b in T["noms"]], T["haut"]
EAU = np.isin(V, [i for i, b in enumerate(noms) if b.startswith("water")])
S = ~EAU & ~np.isin(V, [i for i, b in enumerate(noms) if b == "air" or "carpet" in b or b.startswith("light[")])
F = json.loads((ICI / "ile.json").read_text("utf8"))
D = F["depart"]


def pieds(x, z, y):
    for yy in range(y + 1, y - 3, -1):
        if S[yy - 1, z, x] and not S[yy:yy + 3, z, x].any() and not EAU[yy, z, x]:
            return yy


# ---- jusqu'où peut-on marcher, et en combien de pas ?
debut = (D["x"] + C, D["z"] + C, D["y"])
pas, q = {debut: 0}, deque([debut])
while q:
    x, z, y = q.popleft()
    for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        u, w = x + a, z + b
        if 0 <= u < N and 0 <= w < N and (v := pieds(u, w, y)) and (u, w, v) not in pas:
            pas[u, w, v] = pas[x, z, y] + 1
            q.append((u, w, v))
cases = np.array([(*k, d) for k, d in pas.items()])
la = set(pas)
pris = []


def degage(x, z, y, r, h):
    return all(any((x + a, z + b, y + e) in la for e in (0, 1, -1)) for a in range(-r, r + 1) for b in range(-r, r + 1)) and not S[y + 1:y + h, z - r:z + r + 1, x - r:x + r + 1].any()


def pres(cx, cy, cz, r=1, h=3, ecart=3., loin=14):
    """La place libre la plus proche d'un point (coordonnées du monde)."""
    d = np.hypot(np.hypot(cases[:, 0] - C + .5 - cx, cases[:, 1] - C + .5 - cz), 3 * (cases[:, 2] - cy))
    for i in np.argsort(d)[:900]:
        x, z, y, _ = (int(v) for v in cases[i])
        if d[i] > loin:
            break
        if degage(x, z, y, r, h) and all(np.hypot(x - a, z - b) >= ecart or abs(y - c) > 4 for a, b, c in pris):
            return x, z, y
    return None


def yaw_vers(x, z, u, w):
    return int(round(np.degrees(np.arctan2(-(u - x), w - z)) / 5) * 5 + 180) % 360 - 180


postes, coffres = [], []


def poste(m, cx, cy, cz, yaw=None, **k):
    p = pres(cx, cy, cz, **k)
    if not p:
        raise SystemExit(f"Pas de place pour {m} près de {cx:.0f} {cy} {cz:.0f}")
    pris.append(p)
    x, z, y = p
    if yaw is None:                                                            # tourné vers l'endroit d'où l'on vient : la case voisine la plus proche du départ
        ici = pas[p]
        m_ = (np.abs(cases[:, 0] - x) < 9) & (np.abs(cases[:, 1] - z) < 9) & (np.abs(cases[:, 2] - y) < 5)
        v = cases[m_]
        v = v[np.argmin(v[:, 3])]
        yaw = yaw_vers(x, z, v[0], v[1]) if v[3] < ici else 0
    postes.append({"monstre": m, "x": x - C + .5, "y": y, "z": z - C + .5, "yaw": int(yaw)})


# ---- la rampe : A = angle parcouru, Yr = hauteur, W = largeur
A, Yr, W, R = T["angles"], T["hauteurs"], T["largeurs"], T["rayons"]
def rampe(y, t=.5):
    """Point de la rampe à cette hauteur ; t = 0 au bord du vide, 1 contre la paroi. Au milieu du palier s'il y en a un."""
    i = np.nonzero(np.abs(Yr - y) < .13)[0]
    i = i[len(i) // 2]
    r = R[int(y)] - W[i] * (1 - t)
    return r * np.cos(A[i]), int(round(Yr[i])) + 1, r * np.sin(A[i])


for m, y, t in (("collegoutte", 225, .5), ("collegoutte", 223.5, .4), ("collegoutte", 215, .3), ("collegoutte", 215, .7), ("digerouille", 206, .5), ("digerouille", 200, .5), ("crachecolle", 193, .6), ("collegoutte", 193, .25), ("collegoutte", 190, .5),
                ("digerouille", 182, .5), ("digerouille", 180, .5), ("crachecolle", 171, .65), ("digerouille", 171, .25), ("collegoutte", 162, .5), ("collegoutte", 160, .5), ("collegoutte", 158, .5), ("digerouille", 149, .3), ("crachecolle", 149, .7),
                ("digerouille", 138, .5), ("digerouille", 136, .5), ("collegoutte", 125, .3), ("collegoutte", 125, .7), ("crachecolle", 125, .5), ("digerouille", 112, .5), ("collegoutte", 107, .5)):
    poste(m, *rampe(y, t), ecart=2.6)
# ---- la rive du lac et ses îlots
L = T["ligne"]                                                                 # le tunnel part d'ici
fin = A[-1]
sortie = np.arctan2(L[0, 2], L[0, 0])
tour = (sortie - fin) % (2 * np.pi)
for k, m in enumerate(("digerouille", "crachecolle", "digerouille", "collegoutte", "collegoutte", "digerouille")):
    a = fin + tour * (k + 1) / 7
    poste(m, 38 * np.cos(a), RIVE + 1, 38 * np.sin(a))
    if k % 2 == 0:
        a = fin - (2 * np.pi - tour) * (k + 1) / 7
        poste("crachecolle" if k == 2 else "digerouille", 38 * np.cos(a), RIVE + 1, 38 * np.sin(a))
for a, r in ((40, 17), (165, 19)):
    poste("crachecolle" if a == 40 else "collegoutte", r * np.cos(np.radians(a)), RIVE + 2, r * np.sin(np.radians(a)))
# ---- les boyaux
for u, m in ((.16, "collegoutte"), (.18, "collegoutte"), (.27, "digerouille"), (.36, "crachecolle"), (.45, "collegoutte"), (.47, "collegoutte"), (.55, "digerouille"), (.63, "digerouille"), (.72, "crachecolle"), (.8, "collegoutte"), (.83, "digerouille")):
    x, y, z = L[int(u * (len(L) - 1))]
    poste(m, x, int(round(y - 3)), z, ecart=2.5, h=3)
# ---- le Fond : le chef est assise sur le Goulot, elle regarde l'entrée du tunnel
e = L[-30]
postes.insert(0, {"monstre": "gluargantua", "x": .5, "y": FOND + 1, "z": .5, "yaw": yaw_vers(0, 0, e[0], e[2])})
F["chef"] = {"monstre": "gluargantua", "nom": "Gluargantua", "reveil": "Le bouchon a faim", "victoire": "Elle recrache le tube de lubrifiant", "zone": {"x": .5, "y": FOND + 1, "z": .5, "rayon": 21}}

# ============================================================ les coffres, adossés à une paroi
def coffre(contenu, cx, cy, cz, loin=16):
    choix = []
    d = np.hypot(np.hypot(cases[:, 0] - C + .5 - cx, cases[:, 1] - C + .5 - cz), 3 * (cases[:, 2] - cy))
    for i in np.argsort(d)[:700]:
        x, z, y, _ = (int(v) for v in cases[i])
        if d[i] > loin:
            break
        if V[y, z, x] or any(np.hypot(x - a, z - b) < 2 and abs(y - c) < 4 for a, b, c in pris):
            continue
        for sens, dx, dz in (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1)):
            if S[y:y + 2, z - dz, x - dx].all() and (x + dx, z + dz, y) in la and (x + 2 * dx, z + 2 * dz, y) in la:
                choix.append((d[i], x, y, z, sens))
        if choix:
            break
    if not choix:
        raise SystemExit(f"Pas de mur pour un coffre {contenu} près de {cx:.0f} {cy} {cz:.0f}")
    _, x, y, z, sens = min(choix)
    pris.append((x, z, y))
    coffres.append({"x": x - C, "y": y, "z": z - C, "sens": sens, "contenu": contenu})


for i, ((tx, ty, tz), c) in enumerate(zip(T["tentes"], ("guichet", "guichet"))):     # au fond de chaque tente, ouvert vers l'est
    coffres.append({"x": int(tx) - 3, "y": int(ty), "z": int(tz), "sens": "east", "contenu": c})
    pris.append((int(tx) - 3 + C, int(tz) + C, int(ty)))
for y, c in ((215, "coinces"), (193, "coinces"), (171, "gosier"), (149, "gosier"), (125, "coinces")):
    coffre(c, *rampe(y, .97))
for k in (.25, .6, .9):
    a = fin + tour * k
    coffre("panse", 43 * np.cos(a), RIVE + 1, 43 * np.sin(a))
a = fin - (2 * np.pi - tour) * .5
coffre("panse", 43 * np.cos(a), RIVE + 1, 43 * np.sin(a))
for u in (.31, .5, .76):
    x, y, z = L[int(u * (len(L) - 1))]
    coffre("boyaux", x, int(round(y - 3)), z)
for a in (70, 190, 310):
    coffre("fond", 25 * np.cos(np.radians(a)), FOND + 1, 25 * np.sin(np.radians(a)))
# la Sortie : personne n'y va à pied, on y tombe
coffres += [{"x": 6, "y": SORTIE + 1, "z": 2, "sens": "west", "contenu": "sortie"}, {"x": -7, "y": SORTIE + 1, "z": 2, "sens": "east", "contenu": "sortie"}]

# ============================================================ le décor : panneaux, coincés, feux
cmd = []
bloc = lambda x, y, z, b: cmd.append(f"setblock {x} {y} {z} minecraft:{b}")
J = lambda t: json.dumps(t, ensure_ascii=False)


def panneau(x, y, z, vers, lignes, bois="oak"):
    """vers = angle du regard de celui qui lit, retourné : 0 = le texte regarde le sud, 4 = l'ouest, 8 = le nord, 12 = l'est"""
    l = (list(lignes) + [""] * 4)[:4]
    bloc(x, y, z, f"{bois}_sign[rotation={vers}]{{front_text:{{messages:[{','.join(J(t) for t in l)}],color:\"black\"}}}}")


sol = lambda x, z: int(haut[z + C, x + C]) + 1
panneau(40, sol(40, 4), 4, 12, ["Gloutonnoir", "", "Prochain niveau :", "en bas"])
panneau(33, sol(33, -2), -2, 12, ["Prenez un numéro", "", "Attente estimée :", "212 ans"])
panneau(36, sol(36, 0), 0, 12, ["File d'attente", "", "On ne double pas.", "On ne pousse pas."])
bloc(39, sol(39, 14), 14, "campfire[lit=true]")
bloc(-31, sol(-31, -7), -7, "campfire[lit=true]")
panneau(-33, sol(-33, -4), -4, 12, ["Ici campent ceux", "qui réfléchissent", "encore."])
ecrits = [(217, ["Plus que", "4 811 personnes", "devant vous"]), (204, ["Il est interdit", "de fondre", "sur la rampe"]), (186, ["Numéro 2 317,", "si tu lis ceci :", "j'ai gardé", "ta place"]), (175, ["Ne regarde pas", "les murs"]), (155, ["Ils te regardent", "déjà"]),
          (142, ["Saut autorisé.", "Elle ne mâche", "jamais."]), (116, ["LAC", "Baignade", "très courte"])]
for y, l in ecrits:
    x, yy, z = rampe(y, .9)
    p = pres(x, yy, z, r=0, h=3, ecart=1.6, loin=8)
    if p:
        pris.append(p)
        i = np.nonzero(np.abs(Yr - y) < .13)[0][0]
        vers = int(round(((np.degrees(A[i]) + 180) % 360) / 22.5)) % 16                                  # lisible en descendant
        panneau(p[0] - C, p[2], p[1] - C, vers, l)
x, y, z = L[70]
p = pres(x, int(round(y - 3)), z, r=0, h=3, ecart=1.6, loin=8)
panneau(p[0] - C, p[2], p[1] - C, int(round((np.degrees(np.arctan2(z, x)) + 90) % 360 / 22.5)) % 16, ["Les boyaux.", "Gardez les bras", "le long du corps"])
x, y, z = L[-90]
p = pres(x, int(round(y - 3)), z, r=0, h=3, ecart=1.6, loin=8)
panneau(p[0] - C, p[2], p[1] - C, int(round((np.degrees(np.arctan2(z, x)) + 90) % 360 / 22.5)) % 16, ["Guichet fermé.", "La gérante", "est assise", "dessus."])
panneau(-3, SORTIE + 1, -7, 0, ["Tu es passé.", "Personne n'avait", "réussi avant toi."])
panneau(2, SORTIE + 1, -7, 0, ["NIVEAU SUIVANT", "", "par l'anneau"])

# les coincés : des armures à moitié avalées par les parois, le bras tendu
r = np.random.default_rng(5)
B = np.isin(V, [i for i, b in enumerate(noms) if b in ("cyan_wool", "light_blue_wool", "light_blue_concrete", "cyan_concrete", "cyan_stained_glass")])
coince = []
pts = [(*rampe(y, 1.03), 0) for y in np.arange(226, 108, -5.2)] + [(45 * np.cos(a), RIVE + 1, 45 * np.sin(a), 0) for a in np.arange(.3, 6.2, .55)] + [(26.4 * np.cos(a), FOND + 1, 26.4 * np.sin(a), 0) for a in np.arange(.2, 6.2, .5)] + [(*(L[int(u * 899)] + (0, -3, 0)), 1) for u in np.arange(.15, .9, .06)]
MAT, TETES = ("iron", "chainmail", "leather", "golden", "copper"), ("skeleton_skull", "skeleton_skull", "iron_helmet", "chainmail_helmet", "golden_helmet", "leather_helmet", "copper_helmet")
for cx, cy, cz, _ in pts:
    d = np.hypot(np.hypot(cases[:, 0] - C + .5 - cx, cases[:, 1] - C + .5 - cz), 3 * (cases[:, 2] - cy))
    ok = False
    for i in np.argsort(d)[:160]:
        x, z, y, _ = (int(v) for v in cases[i])
        for dx, dz in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            e = int(r.integers(0, 2))
            if B[y + e:y + e + 2, z + dz, x + dx].all() and not any(np.hypot(x - a, z - b) < 3 and abs(y - c) < 5 for a, b, c in pris):
                pris.append((x, z, y))
                px, pz = x + .5 + dx * .46 - C, z + .5 + dz * .46 - C                                 # le dos dans le slime ; plus loin, ils seraient tout noirs
                yaw = {(1, 0): 90, (-1, 0): -90, (0, 1): 180, (0, -1): 0}[dx, dz] + int(r.integers(-25, 26))
                m = MAT[r.integers(5)]
                eq = [f'head:{{id:"minecraft:{TETES[r.integers(len(TETES))]}",count:1}}']
                if r.random() < .8:
                    eq.append(f'chest:{{id:"minecraft:{m}_chestplate",count:1}}')
                if r.random() < .5:
                    eq.append(f'legs:{{id:"minecraft:{m}_leggings",count:1}}')
                if r.random() < .55:
                    eq.append(f'mainhand:{{id:"minecraft:{r.choice(["iron_sword", "stone_sword", "torch", "paper", "lantern", "iron_pickaxe", "map"])}",count:1}}')
                v = lambda a, b: f"{r.uniform(a, b):.0f}f"
                coince.append(f'summon minecraft:armor_stand {px:.2f} {y + e - .25:.2f} {pz:.2f} {{Tags:["gloutonnoir.terrain.coince"],Rotation:[{yaw}f,0f],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,DisabledSlots:4144959,equipment:{{{",".join(eq)}}},'
                              f'Pose:{{Head:[{v(-25, 25)},{v(-20, 20)},{v(-20, 20)}],RightArm:[{v(-130, -60)},{v(-20, 20)},{v(-20, 25)}],LeftArm:[{v(-140, -20)},{v(-20, 20)},{v(-25, 20)}],RightLeg:[{v(-10, 30)},0f,{v(0, 12)}],LeftLeg:[{v(-20, 20)},0f,{v(-12, 0)}]}}}}')
                ok = True
                break
        if ok:
            break
x0, x1 = -64, 63
bas = "gloutonnoir:terrain/decor"
fn = ICI / "datapacks/gloutonnoir-terrain/data/gloutonnoir/function/terrain/decor.mcfunction"
texte = ["# Pose ce que le monde vierge ne contient pas : panneaux, feux de camp, et les coincés à moitié avalés par les parois.", "# Fabriqué par terrain/placer.py : change-le là-bas.", f"forceload add {x0} {x0} {x1} {x1}"]
texte += [f"execute unless loaded {x} 100 {z} run return run schedule function {bas} 10t replace" for x in (x0, 0, x1) for z in (x0, 0, x1)]
texte += ["kill @e[type=minecraft:armor_stand,tag=gloutonnoir.terrain.coince]", *cmd, *coince, f"forceload remove {x0} {x0} {x1} {x1}", "function gloutonnoir:terrain/termine"]
fn.write_text("\n".join(texte) + "\n", "utf8", newline="\n")
p = fn.parent / "installer.mcfunction"
p.write_text("\n".join([l for l in p.read_text("utf8").strip().split("\n") if not l.startswith("function ")] + [f"function {bas}"]) + "\n", "utf8", newline="\n")

F["tentes"] = [{"nom": n, "x": x, "y": y, "z": z, "rayon": k} for n, x, y, z, k in (("La file d'attente", 35, 234, 0, 8), ("Le Gosier", 0, 180, 0, 30), ("La Panse", 0, RIVE + 1, 0, 43), ("Le Fond", 0, FOND + 1, 0, 27), ("La Sortie", 0, SORTIE + 1, 0, 10))]
F["postes"], F["coffres"] = postes, coffres
t = json.dumps({k: v for k, v in F.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in F[k]) + "\n  ]"
(ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
compte = {}
for q in postes:
    compte[q["monstre"]] = compte.get(q["monstre"], 0) + 1
print(compte, len(postes), "monstres,", len(coffres), "coffres,", len(cmd), "panneaux et feux,", len(coince), "coincés ; du départ au Fond :", min(d for (x, z, y), d in pas.items() if y == FOND + 1 and np.hypot(x - C, z - C) < 20), "pas")
