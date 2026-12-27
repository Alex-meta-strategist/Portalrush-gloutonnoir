# Collegoutte. Commence l'action « pounce ».
scoreboard players set @s moteur.action 1
scoreboard players set @s moteur.recharge2 90
scoreboard players operation @s moteur.recharge2 += #t moteur.var
scoreboard players set @s moteur.recharge 45
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
execute on vehicle at @s run playsound minecraft:entity.slime.squish_small hostile @a[distance=..48] ~ ~ ~ 1.2 0.6
function gloutonnoir:monstres/collegoutte/anim/pounce_prepare
