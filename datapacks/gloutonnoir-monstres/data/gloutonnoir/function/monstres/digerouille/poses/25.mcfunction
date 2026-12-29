# Digérouille, animation « death », pose 10
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0008f,-1.74354f,0.0103f],left_rotation:[0.0902f,-0.0005f,-0.0061f,0.9959f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6592f,-2.22914f,0.4926f],left_rotation:[0.088f,-0.1505f,-0.011f,0.9846f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
