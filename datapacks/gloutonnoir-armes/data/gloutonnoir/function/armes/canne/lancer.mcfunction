# Canne à Colle : clic droit, une boule de colle toutes les 1,2 seconde.
scoreboard players operation @s gloutonnoir.armes.recharge = #t gloutonnoir.armes.var
scoreboard players add @s gloutonnoir.armes.recharge 24
execute anchored eyes positioned ^-.25 ^-.2 ^.9 run summon minecraft:snowball ~ ~ ~ {Tags:["gloutonnoir.armes.tir","gloutonnoir.armes.neuf"],NoGravity:1b,Item:{id:"minecraft:slime_ball",count:1,components:{"minecraft:item_model":"gloutonnoir:monstres/crachecolle/crachat"}}}
data modify entity @n[type=minecraft:snowball,tag=gloutonnoir.armes.tir,tag=gloutonnoir.armes.neuf] Owner set from entity @s UUID
execute store result score @s gloutonnoir.armes.lanceur run data get entity @s UUID[0]
execute rotated as @s positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^1.5 {Tags:["gloutonnoir.armes.vecteur"]}
data modify entity @n[type=minecraft:snowball,tag=gloutonnoir.armes.tir,tag=gloutonnoir.armes.neuf] Motion set from entity @e[type=minecraft:marker,tag=gloutonnoir.armes.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=gloutonnoir.armes.vecteur]
execute store result entity @n[type=minecraft:snowball,tag=gloutonnoir.armes.tir,tag=gloutonnoir.armes.neuf] Item.components."minecraft:custom_data".lance_a int 1 run scoreboard players get #t gloutonnoir.armes.var
scoreboard players operation #tirs gloutonnoir.armes.var = #t gloutonnoir.armes.var
scoreboard players add #tirs gloutonnoir.armes.var 60
tag @e[type=minecraft:snowball,tag=gloutonnoir.armes.tir] remove gloutonnoir.armes.neuf
playsound minecraft:entity.llama.spit player @a[distance=..48] ~ ~ ~ 1.4 0.8
