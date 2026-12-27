# Collegoutte, animation « idle », pose 14
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0039f,-0.6782f,0f],left_rotation:[0f,0f,-0.0044f,1f],scale:[0.98f,1.042f,0.98f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0076f,-0.1465f,-0.0207f],left_rotation:[0.0203f,0.0013f,0.0004f,0.9998f],scale:[0.98f,1.0419f,0.9801f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0061f,0.0503f,0.0043f],left_rotation:[0.1836f,0.002f,0.0076f,0.983f],scale:[0.98f,1.0339f,0.9881f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0264f,-0.7083f,-0.0078f],left_rotation:[0.0661f,-0.108f,-0.0025f,0.992f],scale:[0.98f,1.0409f,0.9811f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0264f,-0.7882f,0.4471f],left_rotation:[0f,0f,-0.0044f,1f],scale:[0.98f,1.042f,0.98f],right_rotation:[0f,0f,0f,1f]}}
