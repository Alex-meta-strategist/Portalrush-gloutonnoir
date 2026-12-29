# Crachecolle, animation « death », pose 11
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0211f,-1.05257f,-0.23f],left_rotation:[0.1108f,-0.0277f,-0.2412f,0.9637f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3433f,-0.34357f,-0.706f],left_rotation:[-0.5666f,0.1417f,-0.1971f,0.7874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
