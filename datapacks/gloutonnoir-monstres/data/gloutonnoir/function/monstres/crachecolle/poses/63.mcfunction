# Crachecolle, animation « idle », pose 12
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0956f,-0.51206f,0.9805f],left_rotation:[-0.0153f,-0.0876f,-0.0013f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
