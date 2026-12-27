# Crachecolle, animation « crache », pose 14
scoreboard players set @s moteur.pose 29
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1875f,0.04819f,0.6092f],left_rotation:[-0.0707f,0f,0f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1875f,0.04819f,0.6092f],left_rotation:[-0.0707f,0f,0f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
