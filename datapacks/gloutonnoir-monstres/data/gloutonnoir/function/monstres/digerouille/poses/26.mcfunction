# Digérouille, animation « death », pose 11
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-2.20183f,-0.0438f],left_rotation:[0f,0f,0f,1f],scale:[1.3333f,1f,1.4f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
