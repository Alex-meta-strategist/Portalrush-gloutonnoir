# Collegoutte, animation « death », pose 6
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.99203f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.55f,0.32f,1.55f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.92123f,-0.1244f],left_rotation:[-0.3007f,0f,0f,0.9537f],scale:[1.675f,0.7054f,1.1996f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.78713f,-0.1327f],left_rotation:[0.2334f,0f,0f,0.9724f],scale:[1.55f,0.5735f,1.2965f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.054f,-1.05313f,-0.0146f],left_rotation:[0f,0f,0f,1f],scale:[1.675f,0.23f,1.675f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.04913f,0.7579f],left_rotation:[0f,0f,0f,1f],scale:[1.5075f,0.069f,1.34f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
