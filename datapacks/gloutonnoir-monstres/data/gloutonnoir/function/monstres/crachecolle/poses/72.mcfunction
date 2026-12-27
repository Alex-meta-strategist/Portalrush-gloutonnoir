# Crachecolle, animation « walk », pose 8
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.15857f,-0.0875f],left_rotation:[0f,0f,0f,1f],scale:[1f,0.98f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0079f,-0.69537f,-0.2283f],left_rotation:[0.0957f,-0.0086f,-0.0896f,0.9913f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0751f,-0.17167f,-0.1335f],left_rotation:[0.0437f,-0.0038f,-0.0899f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
