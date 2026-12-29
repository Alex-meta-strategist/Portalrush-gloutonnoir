# Digérouille, animation « death », pose 19
scoreboard players set @s moteur.pose 35
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0091f,-2.00265f,1.3751f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.3027f,-2.18645f,1.0207f],left_rotation:[-0.6126f,-0.3102f,-0.3208f,0.6523f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-2.20175f,-0.05f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
