# Gluargantua, animation « death », pose 25
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0028f,-2.18684f,0.8692f],left_rotation:[-0.2602f,-0.0063f,-0.0019f,0.9655f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0413f,-2.90834f,1.2005f],left_rotation:[0.2512f,-0.1021f,0.071f,0.9599f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.035f,-2.90834f,1.2118f],left_rotation:[0.2516f,0.0968f,-0.07f,0.9604f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0351f,-0.22164f,0.0371f],left_rotation:[-0.3993f,-0.0076f,-0.0116f,0.9167f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9137f,-0.36064f,1.5629f],left_rotation:[-0.3815f,0.2392f,-0.1185f,0.885f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
