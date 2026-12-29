# Crachecolle, animation « death », pose 17
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.39191f,-1.7156f],left_rotation:[0f,0f,0f,1f],scale:[1.7f,0.1f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
