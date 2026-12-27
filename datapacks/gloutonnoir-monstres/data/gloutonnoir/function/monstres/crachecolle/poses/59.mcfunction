# Crachecolle, animation « idle », pose 8
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{translation:[-0.0362f,-0.5163f,0.6451f],left_rotation:[-0.0153f,-0.0876f,-0.0013f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
