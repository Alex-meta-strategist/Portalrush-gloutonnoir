# Collegoutte, animation « death », pose 7
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.07682f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.815f,0.125f,1.815f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.97522f,-0.1536f],left_rotation:[0.2334f,0f,0f,0.9724f],scale:[1.795f,0.4851f,1.4549f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
