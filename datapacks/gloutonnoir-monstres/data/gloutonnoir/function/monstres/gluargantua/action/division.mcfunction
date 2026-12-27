# Gluargantua. Commence l'action « division ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 76..96
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 560
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/gluargantua/anim/division
