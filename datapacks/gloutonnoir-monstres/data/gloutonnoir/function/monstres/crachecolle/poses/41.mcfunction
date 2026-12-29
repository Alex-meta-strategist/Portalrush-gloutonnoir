# Crachecolle, animation « death », pose 10
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.408f,-1.30658f,1.9572f],left_rotation:[0.7001f,-0.2082f,-0.0917f,0.6769f],scale:[1.3022f,1.3693f,0.4935f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.1199f,-1.34918f,1.9584f],left_rotation:[0.6995f,-0.2024f,-0.097f,0.6785f],scale:[1.3038f,1.3686f,0.4927f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3481f,-0.31958f,-0.6653f],left_rotation:[-0.5326f,0.1299f,-0.2008f,0.8119f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.703 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
