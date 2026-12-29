# Collegoutte, animation « death », pose 1
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.42578f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.865f,1.34f,0.865f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.25542f,-0.0247f],left_rotation:[-0.0189f,0f,0f,0.9998f],scale:[0.865f,1.3393f,0.8657f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.51412f,-0.0301f],left_rotation:[0.0691f,0f,0f,0.9976f],scale:[0.865f,1.331f,0.874f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0279f,-0.51918f,-0.0076f],left_rotation:[0f,0f,0f,1f],scale:[0.865f,1.34f,0.865f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.60578f,0.3979f],left_rotation:[0f,0f,0f,1f],scale:[1.038f,1.608f,1.038f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.431 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
