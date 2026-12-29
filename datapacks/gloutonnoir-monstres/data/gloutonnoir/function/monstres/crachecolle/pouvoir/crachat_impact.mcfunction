# La colle éclate : dégâts, et on a les pieds collés trois secondes.
execute if entity @s[tag=!gloutonnoir.monstres.gros] positioned ~ ~-1 ~ as @e[type=#moteur:cibles,tag=moteur.proie,distance=..1.8] run function moteur:frapper {degats:1.2,magie:100,element:"sculk",par:"@n[tag=gloutonnoir.monstres.crachecolle,distance=..48]"}
execute if entity @s[tag=gloutonnoir.monstres.gros] positioned ~ ~-1 ~ as @e[type=#moteur:cibles,tag=moteur.proie,distance=..2.6] run function moteur:frapper {degats:1.6,magie:100,element:"sculk",par:"@n[tag=gloutonnoir.monstres.gluargantua,distance=..64]"}
execute positioned ~ ~-1 ~ as @a[tag=moteur.proie,distance=..2.6] run function gloutonnoir:monstres/crachecolle/pouvoir/engluer
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~ ~ .5 .5 .5 0.2 50 normal @a[distance=..64]
playsound minecraft:entity.slime.squish hostile @a[distance=..48] ~ ~ ~ 1.6 0.7
kill @s
