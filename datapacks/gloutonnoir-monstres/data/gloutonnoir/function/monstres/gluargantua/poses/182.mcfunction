# Gluargantua, animation « plat_ventre », pose 24
scoreboard players set @s moteur.pose 183
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3583f,-3.23835f,-4.2716f],left_rotation:[-0.0497f,-0.0614f,-0.0031f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7064f,0.67165f,1.4902f],left_rotation:[-0.1976f,-0.04f,0.1292f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7064f,0.67165f,1.4902f],left_rotation:[-0.1976f,0.04f,-0.1292f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
