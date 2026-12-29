# Collegoutte, animation « death », pose 10
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.11369f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.95f,0.04f,1.95f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.08969f,-0.4382f],left_rotation:[-0.4462f,0f,0f,0.8949f],scale:[1.95f,1.2582f,0.7318f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
