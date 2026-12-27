# Gluargantua. Cache sa barre de vie et renvoie ses renforts.
bossbar set gloutonnoir:monstres/gluargantua players
execute as @e[type=minecraft:item_display,tag=gloutonnoir.monstres.renfort] at @s run function moteur:monstre/effacer
