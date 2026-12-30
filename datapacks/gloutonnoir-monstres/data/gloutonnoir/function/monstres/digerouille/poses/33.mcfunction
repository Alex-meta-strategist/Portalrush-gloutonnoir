# Digérouille, animation « death », pose 18
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0168f,-1.94346f,1.3827f],left_rotation:[0.5968f,-0.2728f,-0.2805f,0.7006f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3768f,-2.06606f,1.052f],left_rotation:[-0.6542f,0.2057f,0.0688f,0.7246f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5176f,-2.08096f,1.6157f],left_rotation:[-0.6919f,-0.2931f,-0.414f,0.5138f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
