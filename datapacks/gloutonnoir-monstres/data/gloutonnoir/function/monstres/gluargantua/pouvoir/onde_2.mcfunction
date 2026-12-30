# Gluargantua. L'onde de slime passe à 4.0 blocs : on l'évite en sautant.
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=2.6..5.4,tag=!gloutonnoir.monstres.avale] if predicate moteur:au_sol run function moteur:frapper {degats:2.2,magie:50,element:"sculk",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:block.slime_block.fall hostile @a[distance=..48] ~ ~ ~ 1.6 0.74
execute rotated ~0 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~22.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~45 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~67.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~90 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~112.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~135 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~157.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~180 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~202.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~225 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~247.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~270 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~292.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~315 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
execute rotated ~337.5 0 run particle minecraft:block{block_state:"minecraft:cyan_wool"} ^ ^.15 ^4.0 .25 .1 .25 0.1 5 normal @a[distance=..64]
