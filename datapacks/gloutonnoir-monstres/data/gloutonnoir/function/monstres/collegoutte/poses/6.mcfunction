# Collegoutte, animation « bisou », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.76863f,0.3781f],left_rotation:[0.0774f,0f,0f,0.997f],scale:[1.11f,0.82f,1.12f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.36203f,0.4747f],left_rotation:[0.3527f,0f,0f,0.9357f],scale:[1.11f,0.9063f,1.0337f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.22093f,0.5591f],left_rotation:[0.202f,0f,0f,0.9794f],scale:[1.11f,0.8386f,1.1014f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0358f,-0.82033f,0.3601f],left_rotation:[0.0774f,0f,0f,0.997f],scale:[1.11f,0.82f,1.12f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.94683f,0.8677f],left_rotation:[0.0774f,0f,0f,0.997f],scale:[1.1211f,0.8282f,1.1312f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/collegoutte/coup/bisou_8
