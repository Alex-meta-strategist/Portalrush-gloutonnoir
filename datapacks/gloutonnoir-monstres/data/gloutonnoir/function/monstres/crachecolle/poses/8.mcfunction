# Crachecolle, animation « claque », pose 8
scoreboard players set @s moteur.pose 9
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/crachecolle/coup/claque_11
