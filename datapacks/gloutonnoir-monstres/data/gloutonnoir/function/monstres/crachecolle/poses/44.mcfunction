# Crachecolle, animation « death », pose 13
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.38905f,-1.6856f],left_rotation:[0f,0f,0f,1f],scale:[1.6712f,0.1287f,1.4737f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
