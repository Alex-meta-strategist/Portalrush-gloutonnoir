# Crachecolle, animation « idle », pose 6
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0553f,-0.19792f,-0.1405f],left_rotation:[0.055f,-0.004f,-0.0739f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
