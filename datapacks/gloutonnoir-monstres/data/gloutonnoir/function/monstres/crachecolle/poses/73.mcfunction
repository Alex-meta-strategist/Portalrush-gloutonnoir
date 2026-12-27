# Crachecolle, animation « walk », pose 9
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.29286f,-1.0435f],left_rotation:[0.0154f,0f,0f,0.9999f],scale:[1f,0.98f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1774f,-0.01796f,0.8246f],left_rotation:[-0.0352f,-0.0001f,0.0176f,0.9992f],scale:[1f,0.9801f,0.9999f],right_rotation:[0f,0f,0f,1f]}}
