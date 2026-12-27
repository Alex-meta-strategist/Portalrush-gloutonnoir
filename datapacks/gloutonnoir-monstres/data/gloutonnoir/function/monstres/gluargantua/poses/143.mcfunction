# Gluargantua, animation « morsure », pose 2
scoreboard players set @s moteur.pose 144
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
