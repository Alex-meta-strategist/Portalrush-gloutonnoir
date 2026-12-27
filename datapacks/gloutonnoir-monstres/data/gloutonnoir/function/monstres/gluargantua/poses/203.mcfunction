# Gluargantua, animation « postillons », pose 20
scoreboard players set @s moteur.pose 204
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
