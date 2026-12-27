# Gluargantua, animation « division », pose 2
scoreboard players set @s moteur.pose 89
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
