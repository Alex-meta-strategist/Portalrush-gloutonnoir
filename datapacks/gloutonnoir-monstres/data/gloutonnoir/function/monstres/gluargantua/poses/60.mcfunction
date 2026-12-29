# Gluargantua, animation « death », pose 20
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1388f,-3.22979f,0.0635f],left_rotation:[-0.0041f,0.0041f,0.0486f,0.9988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.4041f,-2.15219f,-1.5934f],left_rotation:[-0.0001f,-0.0092f,-0.0077f,0.9999f],scale:[1.4024f,1.4024f,1.4024f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0635f,-2.53709f,1.1389f],left_rotation:[0.1018f,-0.1104f,0.087f,0.9848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0118f,-2.53709f,1.2345f],left_rotation:[0.1057f,0.0649f,-0.0822f,0.9889f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1208f,-0.11479f,0.0744f],left_rotation:[-0.3414f,-0.0338f,-0.0412f,0.9384f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.599 ~ #gloutonnoir:sous_le_corps run tp @s ~ ~-0.5 ~
