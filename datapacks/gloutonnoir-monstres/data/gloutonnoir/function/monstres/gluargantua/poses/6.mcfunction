# Gluargantua, animation « avale », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-2.07003f,0.788f],left_rotation:[-0.3257f,0f,0f,0.9455f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0f,-0.12513f,0.0122f],left_rotation:[-0.3599f,0f,0f,0.933f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.42333f,1.4628f],left_rotation:[-0.3568f,0f,0f,0.9342f],scale:[1.06f,1.4218f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-1.32013f,1.2703f],left_rotation:[0.0117f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8657f,-0.42583f,1.502f],left_rotation:[-0.3445f,0.3049f,-0.1181f,0.88f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.8657f,-0.42583f,1.502f],left_rotation:[-0.3445f,-0.3049f,0.1181f,0.88f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6776f,0.46427f,-0.6762f],left_rotation:[-0.6087f,-0.0272f,0.1181f,0.7841f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6776f,0.46427f,-0.6762f],left_rotation:[-0.6087f,0.0272f,-0.1181f,0.7841f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function gloutonnoir:monstres/gluargantua/coup/avale_8
