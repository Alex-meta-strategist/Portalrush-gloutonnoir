# Collegoutte, animation « pounce_prepare », pose 5
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.43416f,-0.208f],left_rotation:[-0.1736f,0f,0f,0.9848f],scale:[0.85f,1.4f,0.85f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.17324f,-0.4962f],left_rotation:[-0.4617f,0f,0f,0.887f],scale:[0.85f,1.2191f,1.0309f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0.29014f,-0.6749f],left_rotation:[-0.5948f,0f,0f,0.8039f],scale:[0.85f,1.0492f,1.2008f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0274f,-0.52306f,-0.1836f],left_rotation:[-0.1736f,0f,0f,0.9848f],scale:[0.85f,1.4f,0.85f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.46186f,0.2148f],left_rotation:[-0.1736f,0f,0f,0.9848f],scale:[0.85f,1.4f,0.85f],right_rotation:[0f,0f,0f,1f]}}
