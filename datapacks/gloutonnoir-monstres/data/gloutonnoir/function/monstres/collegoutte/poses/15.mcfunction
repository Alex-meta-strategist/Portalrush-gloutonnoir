# Collegoutte, animation « death », pose 5
scoreboard players set @s moteur.pose 16
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.01814f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.64f,0.26f,1.64f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.89384f,-0.1218f],left_rotation:[-0.3007f,0f,0f,0.9537f],scale:[1.64f,0.714f,1.186f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.85164f,-0.1404f],left_rotation:[0.2334f,0f,0f,0.9724f],scale:[1.64f,0.5444f,1.3556f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0529f,-1.05124f,-0.0143f],left_rotation:[0f,0f,0f,1f],scale:[1.64f,0.26f,1.64f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.04114f,0.7482f],left_rotation:[0f,0f,0f,1f],scale:[1.8409f,0.1202f,1.64f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
