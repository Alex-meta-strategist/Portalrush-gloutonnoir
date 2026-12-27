# Gluargantua. Commence l'action « plat_ventre ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 74..92
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function gloutonnoir:monstres/gluargantua/anim/plat_ventre
