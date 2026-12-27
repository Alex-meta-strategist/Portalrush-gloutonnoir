# Crachecolle, animation « crache », pose 16
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.52749f,0.9906f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0417f,-0.21029f,-0.134f],left_rotation:[0.0696f,-0.0043f,-0.0609f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
