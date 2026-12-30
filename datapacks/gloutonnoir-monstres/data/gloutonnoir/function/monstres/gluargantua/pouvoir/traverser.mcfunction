# À chaque tick, exécutée par le siège du joueur avalé : il descend dans la gorge et recule d'anneau en anneau.
scoreboard players operation #ou moteur.var = #t moteur.var
scoreboard players operation #ou moteur.var -= @s gloutonnoir.monstres.fin
execute unless entity @n[type=minecraft:item_display,tag=gloutonnoir.monstres.racine.gluargantua,scores={moteur.mort=0}] run return run function gloutonnoir:monstres/gluargantua/pouvoir/liberer
execute if score #ou moteur.var matches 46.. run return run function gloutonnoir:monstres/gluargantua/pouvoir/liberer
execute if score #ou moteur.var matches 0..5 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^0 ^3 ^2.3 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 6..11 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^0 ^1.9 ^1.2 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 12..18 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^0 ^1.2 ^0.2 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 19..25 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^-0.44 ^1.2 ^-1.3 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 26..32 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^-0.75 ^1.1 ^-2.8 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 33..38 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^-0.5 ^0.8 ^-4.2 run tp @s ~ ~ ~
execute if score #ou moteur.var matches 39..60 at @n[tag=gloutonnoir.monstres.gluargantua] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^0.2 ^0.5 ^-5.4 run tp @s ~ ~ ~
execute at @s unless block ~ ~ ~ #moteur:traversable at @n[tag=gloutonnoir.monstres.gluargantua] run tp @s ~ ~.3 ~
execute if score #q20 moteur.var matches 0 on passengers at @s run function gloutonnoir:monstres/gluargantua/pouvoir/digerer
execute if score #q20 moteur.var matches 10 on passengers at @s run function gloutonnoir:monstres/gluargantua/pouvoir/digerer
