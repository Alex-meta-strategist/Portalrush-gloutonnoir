# Gluargantua, animation « postillons », pose 22
scoreboard players set @s moteur.pose 206
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/gluargantua/coup/postillons_29
