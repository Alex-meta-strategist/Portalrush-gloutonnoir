# Gluargantua, animation « postillons », pose 2
scoreboard players set @s moteur.pose 186
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
