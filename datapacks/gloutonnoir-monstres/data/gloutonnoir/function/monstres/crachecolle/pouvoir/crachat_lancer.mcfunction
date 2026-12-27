# Crachecolle. Crache une boule de colle vers la proie.
tag @n[tag=moteur.proie,distance=..44] add gloutonnoir.monstres.visee
execute unless entity @n[tag=gloutonnoir.monstres.visee,distance=..64] run return 0
execute positioned ^ ^.9 ^1.5 run summon minecraft:snowball ~ ~ ~ {Tags:["gloutonnoir.monstres.crachat","moteur.neuf"],NoGravity:1b,Item:{id:"minecraft:slime_ball",count:1,components:{"minecraft:item_model":"gloutonnoir:monstres/crachecolle/crachat"}}}
execute as @n[type=minecraft:snowball,tag=gloutonnoir.monstres.crachat,tag=moteur.neuf] at @s facing entity @n[tag=gloutonnoir.monstres.visee,distance=..64] eyes positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^.85 {Tags:["moteur.vecteur"]}
data modify entity @n[type=minecraft:snowball,tag=gloutonnoir.monstres.crachat,tag=moteur.neuf] Motion set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos
execute store result entity @n[type=minecraft:snowball,tag=gloutonnoir.monstres.crachat,tag=moteur.neuf] Item.components."minecraft:custom_data".lance_a int 1 run scoreboard players get #t moteur.var
scoreboard players operation #crachat moteur.var = #t moteur.var
scoreboard players add #crachat moteur.var 70
kill @e[type=minecraft:marker,tag=moteur.vecteur]
tag @e[type=minecraft:snowball,tag=gloutonnoir.monstres.crachat] remove moteur.neuf
tag @e[tag=gloutonnoir.monstres.visee,distance=..80] remove gloutonnoir.monstres.visee
playsound minecraft:entity.llama.spit hostile @a[distance=..48] ~ ~ ~ 1.6 0.7
particle minecraft:block{block_state:"minecraft:light_blue_stained_glass"} ^ ^.9 ^1.5 .2 .2 .2 0.12 18 normal @a[distance=..64]
