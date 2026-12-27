# Gluargantua. Choisit une attaque selon la distance (#p1 proche, #p2 moyenne, #p3 loin) et le hasard (#h).
scoreboard players set #p1 moteur.var 0
scoreboard players set #p2 moteur.var 0
scoreboard players set #p3 moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..28] run scoreboard players set #p3 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..28] run scoreboard players set #p3 moteur.var 1
execute if score #p3 moteur.var matches 0 run return 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..8.8] run scoreboard players set #p2 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..8.8] run scoreboard players set #p2 moteur.var 1
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..5.4] run scoreboard players set #p1 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..5.4] run scoreboard players set #p1 moteur.var 1
execute store result score #h moteur.var run random value 1..100
execute if score @s moteur.recharge2 <= #t moteur.var if score @s moteur.vie matches ..68000 run return run function gloutonnoir:monstres/gluargantua/action/division
execute if score #p1 moteur.var matches 1 if score #h moteur.var matches ..24 run return run function gloutonnoir:monstres/gluargantua/action/avale
execute if score #p1 moteur.var matches 1 if score #h moteur.var matches ..58 run return run function gloutonnoir:monstres/gluargantua/action/morsure
execute if score #p2 moteur.var matches 1 if score #h moteur.var matches ..76 run return run function gloutonnoir:monstres/gluargantua/action/toupie
execute if score #p2 moteur.var matches 1 if score #h moteur.var matches ..96 run return run function gloutonnoir:monstres/gluargantua/action/plat_ventre
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..60 run return run function gloutonnoir:monstres/gluargantua/action/postillons
