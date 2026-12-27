# Gluargantua, animation « postillons », pose 31
scoreboard players set @s moteur.pose 215
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.0381f,-2.83653f,1.1797f],left_rotation:[0.3557f,-0.1066f,0.0591f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.0381f,-2.83653f,1.1797f],left_rotation:[0.3557f,0.1066f,-0.0591f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.29173f,1.6691f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.60973f,1.9503f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.7429f,0.66577f,1.5009f],left_rotation:[-0.1887f,-0.0347f,0.1588f,0.9685f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7429f,0.66577f,1.5009f],left_rotation:[-0.1887f,0.0347f,-0.1588f,0.9685f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
