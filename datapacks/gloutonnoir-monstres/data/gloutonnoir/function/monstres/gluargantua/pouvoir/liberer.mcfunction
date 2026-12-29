# Exécutée par le siège : le joueur en descend, derrière la chenille si elle est encore là.
execute on passengers run tag @s add gloutonnoir.monstres.sorti
tag @a[tag=gloutonnoir.monstres.avale] add gloutonnoir.monstres.sorti
execute as @a[tag=gloutonnoir.monstres.sorti] run ride @s dismount
execute as @a[tag=gloutonnoir.monstres.sorti] at @n[tag=gloutonnoir.monstres.gluargantua,distance=..64] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^ ^.3 ^ run tp @s ~ ~ ~
execute as @a[tag=gloutonnoir.monstres.sorti] at @n[tag=gloutonnoir.monstres.gluargantua,distance=..64] rotated as @n[tag=gloutonnoir.monstres.gluargantua] rotated ~ 0 positioned ^.2 ^.3 ^-7 if block ~ ~ ~ #moteur:traversable if block ~ ~1 ~ #moteur:traversable unless block ~ ~-1.5 ~ #moteur:traversable run tp @s ~ ~ ~
execute as @a[tag=gloutonnoir.monstres.sorti] at @s run playsound minecraft:entity.llama.spit hostile @a[distance=..48] ~ ~ ~ 2 0.4
execute as @a[tag=gloutonnoir.monstres.sorti] at @s run particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ~ ~1 ~ .5 .6 .5 0.3 60 normal @a[distance=..64]
effect give @a[tag=gloutonnoir.monstres.sorti] minecraft:slowness 2 1 true
title @a[tag=gloutonnoir.monstres.sorti] actionbar {text:"Recraché par la queue. Personne n'a rien vu.",color:"aqua"}
tag @a remove gloutonnoir.monstres.sorti
tag @a remove gloutonnoir.monstres.avale
kill @s
