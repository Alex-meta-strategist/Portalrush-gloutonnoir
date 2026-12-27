# Crachecolle, animation « claque », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/crachecolle/coup/claque_5
