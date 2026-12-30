# Gluargantua, animation « death », pose 42
scoreboard players set @s moteur.pose 83
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0124f,-1.46767f,1.0625f],left_rotation:[0.1392f,-0.9903f,0f,0f],scale:[1.8f,1.8f,1.8f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
