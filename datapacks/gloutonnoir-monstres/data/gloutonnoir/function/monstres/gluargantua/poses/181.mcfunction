# Gluargantua, animation « plat_ventre », pose 23
scoreboard players set @s moteur.pose 182
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-2.61926f,-0.0312f],left_rotation:[0f,0f,0f,1f],scale:[1.0502f,1.0502f,1.0502f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.701f,-3.06736f,-2.7218f],left_rotation:[-0.0478f,-0.0629f,0.0276f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6617f,0.65684f,1.4557f],left_rotation:[-0.2491f,-0.0531f,0.098f,0.962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6617f,0.65684f,1.4557f],left_rotation:[-0.2491f,0.0531f,-0.098f,0.962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
