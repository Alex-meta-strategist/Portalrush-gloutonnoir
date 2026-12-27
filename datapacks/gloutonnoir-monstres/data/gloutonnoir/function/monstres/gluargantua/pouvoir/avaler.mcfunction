# Gluargantua. Referme la gueule : le joueur le plus proche devant elle est avalé, les autres sont mordus.
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.8 0.4
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^1 ^4 1 .6 1 0.2 40 normal @a[distance=..64]
execute if entity @a[tag=gloutonnoir.monstres.avale] run return 0
execute positioned ^ ^.6 ^3.8 as @p[tag=moteur.proie,distance=..3.2] run function gloutonnoir:monstres/gluargantua/pouvoir/avaler_joueur
