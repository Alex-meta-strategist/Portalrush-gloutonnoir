# Gluargantua, animation « idle », pose 21
scoreboard players set @s moteur.pose 130
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{translation:[-0.1629f,-3.24819f,0.1727f],left_rotation:[-0.0381f,0.1023f,0.014f,0.9939f],scale:[0.9945f,1.0149f,0.9855f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.1269f,-2.83679f,1.2206f],left_rotation:[0.1906f,0.1637f,-0.0556f,0.9663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{translation:[0.15f,-1.19569f,2.507f],left_rotation:[-0.0119f,0.035f,-0.0237f,0.999f],scale:[1.0023f,1.0237f,1f],right_rotation:[0f,0f,0f,1f]}}
