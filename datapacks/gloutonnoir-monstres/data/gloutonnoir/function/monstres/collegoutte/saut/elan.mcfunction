# Collegoutte. Quitte le sol.
scoreboard players set @s moteur.saut 0
tag @s remove gloutonnoir.monstres.touche
execute on vehicle at @s run function moteur:deplacement/bondir
function gloutonnoir:monstres/collegoutte/anim/pounce_air
