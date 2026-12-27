# Gloutonnoir, le trou à slime

![Le trou en jeu](images/en-jeu.jpg)

Une île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Une petite plaine de 90 blocs sur 70, avec au milieu un trou turquoise de 225 blocs de profondeur. C'est un slime, il est très vieux, et il digère depuis 212 ans les aventuriers qui cherchent le niveau suivant. La sortie est tout en bas, mais elle est trop étroite et quelqu'un est assis dessus. Il faut lui reprendre le tube de lubrifiant.

À lire : [l'histoire de l'île](histoire/histoire.md) et [la fiche de son peuple](histoire/peuple.md).

## Installer

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les trois du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/gloutonnoir-textures` dans ton dossier `resourcepacks`, puis active-le dans Options > Packs de ressources.
4. Ouvre le monde. L'île se prépare en quelques secondes : panneaux, coincés, coffres.

## La descente

![Vue de dessus et coupe](images/plan.png)

| Étage | Ce qu'on y trouve |
|---|---|
| **La file d'attente** | Le départ. Des barrières, deux tentes, plus personne |
| **La Gueule et le Gosier** | Une rampe en spirale de près de trois tours, cinq paliers |
| **La Panse** | Un lac qui digère. Les tapis turquoise rebondissent |
| **Les Boyaux** | Un tunnel de 280 blocs qui fait le tour du ventre |
| **Le Fond** | Gluargantua, assise sur la sortie |
| **La Sortie** | L'anneau du niveau suivant |

On peut aussi sauter : au-dessus du lac, une chute ne fait pas mal. Le trou avale, il ne mâche pas.

## Commandes

| Commande | Effet |
|---|---|
| `/function portalrush:menu` | Affiche le menu |
| `/function gloutonnoir:depart` | Va au point de départ |
| `/function gloutonnoir:reinitialiser` | Remet l'île à neuf : habitants et coffres |
| `/function gloutonnoir:armes/recevoir` | Donne les armes et le tube |
| `/function gloutonnoir:monstres/oeufs/recevoir` | Donne les œufs |
| `/function gloutonnoir:histoire/recevoir` | Donne les cinq livres |

## Les habitants

![Les habitants du trou](images/monstres.png)

| Monstre | Points de vie | Nombre | Rôle |
|---|---|---|---|
| [Collegoutte](fiches/collegoutte.md) | 34 | 20 | Petite goutte qui bondit et ralentit |
| [Digérouille](fiches/digerouille.md) | 56 | 18 | Aventurier à moitié digéré, lent et solide |
| [Crachecolle](fiches/crachecolle.md) | 58 | 9 | Escargot-coffre, crache de la colle de loin |
| [Gluargantua](fiches/gluargantua.md) | 1000 | 1 | Le chef, une chenille qui avale les joueurs |

## Les objets

![Les armes et le tube](images/armes.png)

| Objet | Dégâts | Pouvoir | Où |
|---|---|---|---|
| Épée Rongée | 12 | Chaque coup te nourrit et te soigne un peu | Coffres de la rampe |
| Canne à Colle | 6 | Clic droit : une boule de colle (13) qui ralentit autour d'elle | Coffres de la Panse |
| Grande Ventouse | 17 | Aspire les ennemis voisins sur la cible | Coffres des Boyaux |
| **Tube de Lubrifiant** | 1 | Sur le Goulot : il l'ouvre. Ailleurs : 8 s de vitesse, plus aucune colle, et les ennemis proches dérapent | Donné par Gluargantua à chaque joueur présent |

## Brancher l'île suivante

Quand un joueur passe l'anneau, l'île appelle `#gloutonnoir:niveau_suivant`. Tant que personne ne répond, il revient au départ. L'île suivante s'y inscrit avec une fonction qui emmène le joueur (`@s`) et met `#suite gloutonnoir.trou.var` à 1.

## Changer quelque chose

| Pour changer | Va dans | Puis lance |
|---|---|---|
| La place d'un monstre ou d'un coffre, un panneau, un coincé | `terrain/placer.py` | ce script, puis `generer_ile.py` du socle |
| La vie, les dégâts, les attaques d'un monstre | `monstres.json` | `fabriquer_monstres.py` |
| Les chiffres d'une arme | `armes.json` | `fabriquer_armes.py` |
| Un modèle | `blockbench/` | `fabriquer_monstres.py` ou `fabriquer_armes.py` |
| Un pouvoir, le lac, la chute, le Goulot, la Sortie | les dossiers `pouvoir/` et `gloutonnoir-trou` | rien |
| Un coffre ou un livre | `loot_table/coffres/` et `loot_table/livres/` | rien |
| La forme du trou | `terrain/fabriquer_trou.py`, après avoir déplacé `monde/` | ce script, puis `terrain/placer.py` |
