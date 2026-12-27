# Exécutée par un voisin : il file vers la cible.
execute facing entity @n[tag=gloutonnoir.armes.source,distance=..9] feet rotated ~ 0 positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^.25 ^.9 {Tags:["gloutonnoir.armes.vecteur"]}
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=gloutonnoir.armes.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=gloutonnoir.armes.vecteur]
