# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=gloutonnoir.monstres.racine.collegoutte] run return run function gloutonnoir:monstres/collegoutte/jouer_pose with storage moteur:tmp
execute if entity @s[tag=gloutonnoir.monstres.racine.digerouille] run return run function gloutonnoir:monstres/digerouille/jouer_pose with storage moteur:tmp
execute if entity @s[tag=gloutonnoir.monstres.racine.crachecolle] run return run function gloutonnoir:monstres/crachecolle/jouer_pose with storage moteur:tmp
execute if entity @s[tag=gloutonnoir.monstres.racine.gluargantua] run return run function gloutonnoir:monstres/gluargantua/jouer_pose with storage moteur:tmp
