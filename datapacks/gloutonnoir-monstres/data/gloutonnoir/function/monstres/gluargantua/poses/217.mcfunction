# Gluargantua, animation « toupie », pose 2
scoreboard players set @s moteur.pose 218
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/gluargantua/coup/toupie_2
