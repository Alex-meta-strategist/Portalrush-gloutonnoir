# Gluargantua, animation « avale », pose 33
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1767f,-3.22956f,0.0821f],left_rotation:[-0.0198f,0.0443f,-0.0381f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.25f,-2.80866f,-6.4398f],left_rotation:[-0.2007f,0f,0f,0.9796f],scale:[1.23f,1.23f,1.39f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-2.20376f,1.0375f],left_rotation:[-0.1031f,0f,0f,0.9947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0276f,-2.21906f,1.0927f],left_rotation:[-0.0184f,-0.1743f,-0.1443f,0.9739f],scale:[0.9275f,0.9275f,0.9275f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/gluargantua/coup/avale_62
