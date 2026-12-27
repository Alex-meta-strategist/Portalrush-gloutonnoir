# Crachecolle, animation « walk », pose 7
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.86178f,0.5462f],left_rotation:[0.1091f,0f,0f,0.994f],scale:[1f,0.9809f,0.9991f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.52058f,0.7555f],left_rotation:[0.0042f,0f,0f,1f],scale:[1f,0.98f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.57638f,0.8425f],left_rotation:[0.0042f,0f,0f,1f],scale:[1f,0.98f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.58538f,1.1831f],left_rotation:[0.0042f,0f,0f,1f],scale:[1f,0.98f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.203f,-0.01818f,0.8229f],left_rotation:[-0.0381f,-0.0001f,0.0269f,0.9989f],scale:[0.9999f,0.9802f,0.9999f],right_rotation:[0f,0f,0f,1f]}}
