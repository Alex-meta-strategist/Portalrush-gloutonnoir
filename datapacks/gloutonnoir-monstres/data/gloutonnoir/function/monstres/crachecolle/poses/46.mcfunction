# Crachecolle, animation « death », pose 15
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0219f,-1.06673f,-0.2306f],left_rotation:[0.118f,-0.0305f,-0.2485f,0.9609f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.3399f,-0.38843f,-0.79f],left_rotation:[-0.6352f,0.1643f,-0.189f,0.7307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
