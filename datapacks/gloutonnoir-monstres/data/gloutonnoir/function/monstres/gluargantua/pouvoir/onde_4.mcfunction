# Gluargantua. L'onde de slime passe à 7.6 blocs : on l'évite en sautant.
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=6.2..9,tag=!gloutonnoir.monstres.avale] if predicate moteur:au_sol run function moteur:frapper {degats:2.2,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.slime_block.fall hostile @a[distance=..48] ~ ~ ~ 1.6 0.58
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~15 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~30 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~45 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~60 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~75 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~90 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~105 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~120 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~135 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~150 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~165 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~180 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~195 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~210 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~225 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~240 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~255 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~270 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~285 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~300 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~315 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~330 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~345 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^7.6 .25 .1 .25 0.1 5 normal @a[distance=..64]
